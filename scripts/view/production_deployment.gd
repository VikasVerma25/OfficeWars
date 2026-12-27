class_name ProductionDeployment extends Node3D
## Devin's ultimate. Eyes, laptop, wave, a broken world of its own, a stall at 99%, then a punch that finishes the job.
## Timed by the simulation's counters, so it pauses with the fight. Only the last blast runs on after the blow.

const DIR := "res://assets/characters/developer/deployment/%s.png"
const STALL := 100  ## scene frames: the bar sticks
const PUNCH := 152  ## scene frame: the laptop is hit and the bar jumps to 100%
const LASER := Vector2(0.65, 1.2)  ## where the wave leaves the laptop
const HIT_ENDS: Array[int] = [2, 5, 9, 13, 17, 20]  ## frames after a beat
const BLAST_STARTS: Array[int] = [162, 170, 177]  ## scene frames; the fourth picture is the blow itself
const BLAST_ENDS: Array[float] = [0.1, 0.21, 0.33, 0.47, 0.65]  ## seconds after the blow
const WORLD := Vector2(14.5, 8.16)
const WORLD_Y := 1.6
## Middle in metres (x follows the camera), and size.
const DEBRIS: Array[Vector3] = [Vector3(-3.2, 3.2, 1.0), Vector3(-1.5, 3.5, 0.7), Vector3(1.4, 3.3, 0.8), Vector3(3.4, 3.0, 1.1),
	Vector3(-4.3, 1.6, 1.2), Vector3(2.5, 2.1, 0.5), Vector3(4.4, 1.5, 0.9)]

const GLOW := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, blend_add, depth_draw_never;
uniform sampler2D art : source_color, filter_linear_mipmap, repeat_enable;
instance uniform float alpha = 1.0;
instance uniform vec4 window = vec4(0.0, 0.0, 1.0, 1.0);  // corner and size of the part shown
""" + SpriteFigure.RECOLOUR + """
void fragment() {
	ALBEDO = recolour(max(texture(art, window.xy + UV * window.zw).rgb - 0.02, vec3(0.0)));
	ALPHA = alpha;
}
"""
const PAINT := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, depth_draw_never;
uniform sampler2D art : source_color, filter_linear_mipmap;
instance uniform float alpha = 1.0;
""" + SpriteFigure.RECOLOUR + """
void fragment() {
	vec4 c = texture(art, UV);
	ALBEDO = recolour(c.rgb);
	ALPHA = c.a * alpha;
}
"""
## The new world replaces the arena block by block, outwards from the opponent.
const BACKDROP := """
shader_type spatial;
render_mode unshaded, shadows_disabled, depth_draw_never;
uniform sampler2D art : source_color, filter_linear_mipmap;
uniform sampler2D ground : source_color, filter_linear_mipmap;
uniform float reveal = 0.0;
uniform vec2 middle = vec2(0.5);
""" + SpriteFigure.RECOLOUR + """
float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9, 78.2))) * 43758.5); }
void fragment() {
	vec3 c = texture(art, UV).rgb;
	float down = (UV.y - 0.56) / 0.445;
	c = mix(c, texture(ground, vec2(UV.x, clamp(down, 0.0, 1.0))).rgb, smoothstep(0.0, 0.08, down));
	vec2 cell = floor(UV * vec2(64.0, 36.0));
	float ahead = reveal * 1.5 - length((cell / vec2(64.0, 36.0) - middle) * vec2(1.78, 1.0)) - hash(cell) * 0.12;  // a tidy edge, few stray blocks
	c += vec3(0.1, 0.9, 0.8) * smoothstep(0.1, 0.0, ahead) * step(reveal, 0.99);
	ALBEDO = recolour(c);
	ALPHA = reveal > 0.99 ? 1.0 : step(0.0, ahead);
}
"""

var _shaders := {}
var _paints := {}  ## one material per picture
var _waiting: Array[Array] = []  ## pictures still to load: one per frame behind the title, so the game opens sooner
var _pieces: Array[MeshInstance3D] = []
var _world := _piece(&"world_back", BACKDROP, -7.0)
var _aura_floor := _piece(&"aura_floor", GLOW, -0.8)
var _aura_back := _piece(&"aura_back", GLOW, -0.6)
var _beam := _piece(&"beam_body", GLOW, -0.4)
var _head := _piece(&"beam_head", GLOW, -0.3)
var _start := _piece(&"beam_start", GLOW, 0.8)  # behind Devin, in front of the opponent
var _hit := _piece(&"hit_01", GLOW, 2.0)
var _blast := _piece(&"blast_01", GLOW, 2.2)
var _ring := _piece(&"shockwave", GLOW, 2.1)
var _crack := _piece(&"crack_overlay", PAINT, -1.5)
var _debris: Array[MeshInstance3D] = []
var _panels: Array[MeshInstance3D] = []
var _bits: Array[MeshInstance3D] = []

var _was_scene := false
var _after := -1.0  ## seconds since the final blow, or -1
var _me := Vector3.ZERO
var _foe := Vector3.ZERO  ## where the opponent stood, once the blow has thrown them away
var _side := 1.0
var _clock := 0.0


func _init() -> void:
	_waiting.append([_paints[&"world_back"], &"ground", &"world_floor"])
	for i in DEBRIS.size():
		_debris.append(_piece("world_debris_0%d" % (i + 1), PAINT, -1.8))
	for i in 4:
		_panels.append(_piece("panel_0%d" % (i + 1), PAINT, -0.5))
	for i in 24:
		_bits.append(_piece(&"bits", GLOW, 2.3))
		_bits[i].set_instance_shader_parameter(&"window", Vector4(i % 4 * 0.25, i / 4 % 4 * 0.25, 0.25, 0.25))
	for i in 6:
		_material("hit_0%d" % (i + 1), GLOW)
	for i in 8:
		_material("blast_0%d" % (i + 1), GLOW)
	_material(&"beam_stuck", GLOW)


func _process(_delta: float) -> void:
	if _waiting:
		_load_next()


func _load_next() -> void:
	var next: Array = _waiting.pop_back()
	next[0].set_shader_parameter(next[1], load(DIR % next[2]))


## Everything at once but tiny, so nothing has to be prepared in the middle of a fight.
func warm_up(on: bool) -> void:
	for piece in _pieces:
		_show(piece, Vector2(0, 1.2), Vector2.ONE * 0.01, 1.0 if on else 0.0)


## Devin's drawing for this moment, or nothing when the ultimate isn't playing.
func act(sim: CombatSim, i: int) -> StringName:
	var f := sim.fighters[i]
	if f.attack == null or f.attack.id != &"ultimate" or f.data.id != &"developer":
		return &""
	if sim.cinematic_by == i:
		var t := sim.cinematic_frame
		if t >= PUNCH:
			return &"ult_punch"
		if t >= PUNCH - 12:
			return &"ult_windup"
		if t >= STALL:
			return &"ult_stuck"
		for beat in f.attack.beats:
			if t >= beat.x - 6 and t < beat.x + 7:
				return &"ult_windup" if t < beat.x else &"ult_enter"
		return &"ult_type"
	if f.frame < f.attack.startup:
		if sim.hitstop > 0 and f.frame == 0:
			var passed := f.attack.freeze - sim.hitstop
			return &"ult_open" if passed < 26 else (&"ult_float" if passed < 34 else &"ult_type")
		return &"ult_windup" if f.frame < f.attack.startup - 4 else &"ult_enter"
	if _after >= 0.0 or _was_scene:
		return &"ult_punch" if _after < 0.4 else &"ult_done"
	return &"ult_enter" if f.frame < f.attack.startup + f.attack.active else &"ult_done"


## Where the camera should be (x, y, distance), or zero to leave it alone. It leans in for the awkward wait.
func camera(sim: CombatSim) -> Vector3:
	if _was_scene and sim.cinematic_frame > STALL + 4 and sim.cinematic_frame < PUNCH - 8:
		return Vector3(_me.x + _side * 0.3, 1.45, 3.3)
	return Vector3.ZERO


## Returns how dark and how corrupted the arena should look, both 0 to 1.
func draw(delta: float, sim: CombatSim, by: int, views: Array[FighterView], look: float) -> Vector2:
	_clock += delta
	for piece in _pieces:
		piece.visible = false
	var live := by >= 0 and sim.fighters[by].data.id == &"developer"
	var scene := live and sim.cinematic_by == by
	if _was_scene and not scene:
		_after = 0.0
	elif _after >= 0.0:
		_after += delta
	if _after > 1.2 or sim.phase == CombatSim.Phase.INTRO:
		_after = -1.0
	_was_scene = scene
	if not live and _after < 0.0:
		return Vector2.ZERO
	while _waiting:  # someone was very quick
		_load_next()
	if live:
		_side = sim.fighters[by].facing
		_me = views[by].position
		if _after < 0.0:
			_foe = views[1 - by].position
		for paint: ShaderMaterial in _paints.values():
			paint.set_shader_parameter(&"alternate", sim.fighters[by].data.alternate)
	if scene:
		_draw_scene(sim.fighters[by].attack, sim.cinematic_frame, look)
		return Vector2(1, clampf(sim.cinematic_frame / 12.0, 0, 1))
	if _after >= 0.0:
		_draw_after(look)
		return Vector2.ZERO
	return _draw_release(sim, sim.fighters[by])


## Before it lands: energy gathers during the freeze, then the wave crosses the floor.
func _draw_release(sim: CombatSim, f: FighterState) -> Vector2:
	var attack := f.attack
	if f.frame >= attack.startup + attack.active:
		return Vector2.ZERO
	var passed := float(attack.freeze - sim.hitstop) if f.frame == 0 else float(attack.freeze + f.frame)
	_draw_aura(smoothstep(24.0, 44.0, passed))
	for i in 2:
		_draw_panel(i, smoothstep(30.0 + i * 5, 36.0 + i * 5, passed))
	if f.frame >= attack.startup - 3:
		_draw_wave(remap(f.frame, attack.startup - 3, attack.startup + attack.active, 0.9, attack.box.end.x / 1000.0), 1.0, float(f.frame))
	return Vector2(1, 0)


func _draw_scene(attack: AttackData, t: int, look: float) -> void:
	var stuck := t >= STALL and t < PUNCH
	_draw_world(smoothstep(3.0, 30.0, t), look, 0.0)
	_draw_aura(0.22 if stuck else 1.0)
	if stuck:
		_draw_panel(3, smoothstep(STALL + 6.0, STALL + 12.0, t))
		_draw_wave(9.0, 1.0, 0.0, true)
	else:
		for i in 2:
			_draw_panel(i, 1.0 if t < STALL else 0.0)
		_draw_wave(remap(t, 0, 24, 1.4, 9.0) if t < 24 else 9.0, 1.0 + 0.7 * smoothstep(PUNCH, PUNCH + 12.0, t), float(t))
	for beat in attack.beats:
		var since := t - beat.x
		if since >= 0 and since < HIT_ENDS[-1]:
			var n := 0
			while since >= HIT_ENDS[n]:
				n += 1
			_hit.material_override = _paints[StringName("hit_0%d" % (n + 1))]
			_show(_hit, Vector2(_foe.x, _foe.y + 1.2), Vector2(2.3 * _side, 2.3), 0.85)
			_draw_bits(since / 60.0, 1.0, 10)
	if t >= PUNCH:
		_draw_panel(2, 1.0 - smoothstep(PUNCH + 4.0, PUNCH + 16.0, t))
		var grown := smoothstep(PUNCH, PUNCH + 20.0, t)
		_show(_crack, Vector2(_foe.x, _foe.y + 1.2), Vector2(7.1, 4.0) * (0.4 + 0.8 * grown), grown)
	for i in BLAST_STARTS.size():
		if t >= BLAST_STARTS[i]:
			_draw_blast(i, 1.0)


func _draw_after(look: float) -> void:
	_draw_world(1.0 - smoothstep(0.35, 0.95, _after), look, _after)
	_draw_aura(1.0 - smoothstep(0.0, 0.35, _after))
	for i in BLAST_ENDS.size():
		if _after < BLAST_ENDS[i]:
			_draw_blast(i + 3, 1.0 if i < 4 else 1.0 - smoothstep(BLAST_ENDS[3], BLAST_ENDS[4], _after))
			break
	var spread := clampf(_after / 0.5, 0, 1)
	_show(_ring, Vector2(_foe.x, _foe.y + 1.2), Vector2.ONE * lerpf(1.5, 10.0, sqrt(spread)), 1.0 - spread)
	_draw_bits(_after, 2.4, _bits.size())


func _draw_world(reveal: float, look: float, blown: float) -> void:
	if reveal <= 0.0:
		return
	var x := look * 0.72  # as far away as the arena's own wall
	_show(_world, Vector2(x, WORLD_Y), WORLD, 1.0)
	_paints[&"world_back"].set_shader_parameter(&"reveal", reveal)
	_paints[&"world_back"].set_shader_parameter(&"middle", Vector2(0.5 + (_foe.x - x) / WORLD.x, 0.5))
	for i in DEBRIS.size():
		var at := Vector2(DEBRIS[i].x, DEBRIS[i].y)
		at += at.direction_to(Vector2(0, 1.2)) * -6.0 * blown
		at += Vector2(sin(_clock * 0.5 + i * 2.0), cos(_clock * 0.7 + i)) * 0.08
		_show(_debris[i], at + Vector2(look * 0.5, 0), Vector2.ONE * DEBRIS[i].z, smoothstep(0.6, 1.0, reveal))
		_debris[i].rotation.z = sin(_clock * 0.3 + i * 1.7) * 0.25 + blown * (i % 3 - 1) * 3.0


func _draw_aura(power: float) -> void:
	var beat := 1.0 + 0.04 * sin(_clock * 9.0)
	_show(_aura_floor, Vector2(_me.x, 0.33), Vector2(3.0 * beat, 1.0 + 0.2 * power), power * 0.8)
	_show(_aura_back, Vector2(_me.x, 1.35), Vector2(_side, 1) * lerpf(1.8, 3.1, power) * beat, power * 0.75)
	_aura_back.rotation.z = sin(_clock * 1.3) * 0.12


## Holographic windows around the laptop. They pop up tall and settle.
func _draw_panel(i: int, power: float) -> void:
	var at: Vector2 = [Vector2(-0.95, 1.75), Vector2(0.95, 2.05), Vector2(0.85, 2.0), Vector2(0.85, 2.0)][i]
	_show(_panels[i], Vector2(_me.x + at.x * _side, at.y + 0.03 * sin(_clock * 2.0 + i)), Vector2(0.8, 0.6 * power), power * 0.9)


## The wave runs behind the opponent, so they stay readable.
func _draw_wave(length: float, thick: float, t: float, stuck := false) -> void:
	var from := Vector2(_me.x + _side * LASER.x, LASER.y)
	var tall := (1.35 if stuck else 2.0 + 0.12 * sin(t * 0.7)) * thick
	var body := maxf(length - (0.0 if stuck else 0.8), 0.1)
	_beam.material_override = _paints[&"beam_stuck" if stuck else &"beam_body"]
	_beam.set_instance_shader_parameter(&"window", Vector4(-t * 0.045, 0, body / 5.4, 1))
	_show(_beam, from + Vector2(_side * body / 2, 0), Vector2(_side * body, tall), 1.0)
	if stuck:
		return
	_show(_head, from + Vector2(_side * (length - 1.05), 0), Vector2(_side * 2.2, 2.2 * thick), 1.0)
	_show(_start, from + Vector2(_side * 0.35, 0), Vector2(_side * 1.5, 1.5) * thick, 0.85)


func _draw_blast(n: int, alpha: float) -> void:
	_blast.material_override = _paints[StringName("blast_0%d" % (n + 1))]
	_show(_blast, Vector2(_foe.x, _foe.y + 1.2), Vector2(6.4 * _side, 6.4), alpha)


func _draw_bits(since: float, force: float, count: int) -> void:
	var life := 0.35 * force
	for i in count:
		var way := Vector2.from_angle(i * 2.4) * (2.0 + i % 5) * force
		way.x += _side * 2.0 * force
		_show(_bits[i], Vector2(_foe.x, _foe.y + 1.2) + way * since + Vector2(0, -4.0 * since * since),
				Vector2.ONE * (0.3 + 0.08 * (i % 4)), 1.0 - clampf(since / life, 0, 1))
		_bits[i].rotation.z = i + since * (i % 7 - 3) * 3.0


func _show(piece: MeshInstance3D, at: Vector2, size: Vector2, alpha: float) -> void:
	piece.visible = alpha > 0.0
	piece.position.x = at.x
	piece.position.y = at.y
	piece.scale = Vector3(size.x, maxf(size.y, 0.001), 1)
	piece.set_instance_shader_parameter(&"alpha", alpha)


## `order` is how far in front of the opponent it is drawn. Far things really are further away.
func _piece(picture: StringName, shader: String, order: float) -> MeshInstance3D:
	var node := MeshInstance3D.new()
	node.mesh = QuadMesh.new()
	node.material_override = _material(picture, shader)
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	node.position.z = -2.6 if order == -7.0 else (order if order <= -1.5 else 0.3)
	node.sorting_offset = 0.0 if order <= -1.5 else order
	add_child(node)
	_pieces.append(node)
	return node


func _material(picture: StringName, shader: String) -> ShaderMaterial:
	if not _paints.has(picture):
		if not _shaders.has(shader):
			_shaders[shader] = Shader.new()
			_shaders[shader].code = shader
		var paint := ShaderMaterial.new()
		paint.shader = _shaders[shader]
		_waiting.append([paint, &"art", picture])
		_paints[picture] = paint
	return _paints[picture]
