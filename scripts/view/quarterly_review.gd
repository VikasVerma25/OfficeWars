class_name QuarterlyReview extends Node3D
## Morgan's ultimate. The glasses flash, a colossal boardroom slides in like the next slide, five gold columns burst
## through the floor, one for each quarter and one for the forecast, and the red arrow comes down on the opponent.
## Timed by the simulation's counters, so it pauses with the fight. Only the slide out runs on after the blow.

const DIR := "res://assets/characters/project_manager/%s.png"
const RAISE := 26  ## frame of the freeze: from glasses to lifting the floor
const SKY := 92  ## scene frame: both arms up, and the arrow appears
const FALL := 14  ## frames the arrow takes to land
const COLUMN_SCALE := 0.0112  ## metres per pixel
const SPACING := 0.78
const ARROW := 2.7
const ARROW_TIP := Vector2(0.29, -0.5)  ## of its size, from its middle

const PAINT := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, depth_draw_never;
uniform sampler2D art : source_color, filter_linear_mipmap;
instance uniform float alpha = 1.0;
varying float above;
void vertex() { above = (MODEL_MATRIX * vec4(VERTEX, 1.0)).y; }
void fragment() {
	vec4 c = texture(art, UV);
	ALBEDO = c.rgb;
	ALPHA = c.a * alpha * step(0.0, above);  // what is still under the floor can't be seen
}
"""
## The boardroom slides across behind a gold edge, and out again the same way.
const SLIDE := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, depth_draw_never;
uniform sampler2D art : source_color, filter_linear_mipmap;
instance uniform float shown_from = 0.0;
instance uniform float shown_to = 1.0;
void fragment() {
	float edge = min(UV.x - shown_from, shown_to - UV.x);
	ALBEDO = mix(vec3(1.0, 0.72, 0.2), texture(art, UV).rgb, step(0.006, edge));
	ALPHA = step(0.0, edge);
}
"""

var _shaders := {}
var _pieces: Array[MeshInstance3D] = []
var _world := _piece("boardroom", SLIDE, -7.0)
var _columns: Array[MeshInstance3D] = []
var _papers: Array[MeshInstance3D] = []
var _arrow := _piece("arrow", PAINT, 1.5)
var _burst := _piece("clock_hands", PAINT, 2.2)

var _was_scene := false
var _after := -1.0  ## seconds since the final blow, or -1
var _foe := Vector3.ZERO  ## where the opponent stood, once the blow has thrown them away
var _side := 1.0


func _init() -> void:
	for i in 5:
		_columns.append(_piece("column_%d" % (i + 1), PAINT, -0.5 + i * 0.01))
	for i in 12:
		_papers.append(_piece("paper", PAINT, -0.3 if i % 3 else 2.0))


## Everything at once but tiny, so nothing has to be prepared in the middle of a fight.
func warm_up(on: bool) -> void:
	for piece in _pieces:
		_show(piece, Vector2(0, 1.2), Vector2.ONE * 0.01, 1.0 if on else 0.0)


## Morgan's drawing for this moment, or nothing when the ultimate isn't playing.
func act(sim: CombatSim, i: int) -> StringName:
	var f := sim.fighters[i]
	if f.attack == null or f.attack.id != &"ultimate" or f.data.id != &"project_manager":
		return &""
	if sim.cinematic_by == i:
		if sim.cinematic_frame < SKY:
			return &"ult_raise"
		return &"ult_sky" if sim.cinematic_frame < f.attack.cinematic - FALL else &"ult_point"
	if f.frame == 0 and sim.hitstop > f.attack.freeze - RAISE:
		return &"ult_glasses"
	if _was_scene or (_after >= 0.0 and _after < 0.5):
		return &"ult_point"
	return &"ult_raise" if f.frame < f.attack.startup + f.attack.active else &"throw_end"  # dusts off both hands


## Where the camera should be (x, y, distance), or zero to leave it alone. It backs away to fit the whole chart.
func camera(sim: CombatSim) -> Vector3:
	if (_was_scene and sim.cinematic_frame > SKY - 14) or (_after >= 0.0 and _after < 0.35):
		return Vector3(_foe.x, 2.05, 6.8)
	return Vector3.ZERO


## Returns how dark and how corrupted the arena should look, both 0 to 1.
func draw(delta: float, sim: CombatSim, by: int, views: Array[FighterView], look: float) -> Vector2:
	for piece in _pieces:
		piece.visible = false
	var live := by >= 0 and sim.fighters[by].data.id == &"project_manager"
	var scene := live and sim.cinematic_by == by
	if _was_scene and not scene:
		_after = 0.0
	elif _after >= 0.0:
		_after += delta
	if _after > 1.0 or sim.phase == CombatSim.Phase.INTRO:
		_after = -1.0
	_was_scene = scene
	if live and _after < 0.0:
		_side = sim.fighters[by].facing
		_foe = views[1 - by].position
	if scene:
		_draw_scene(sim.fighters[by].attack, sim.cinematic_frame, look)
	elif _after >= 0.0:
		_draw_after(look)
	elif live:
		_draw_approach(sim.fighters[by], views[by].position.x)
		return Vector2(float(sim.fighters[by].frame < sim.fighters[by].attack.startup + sim.fighters[by].attack.active), 0)
	return Vector2(float(scene), 0)


## A small chart runs along the floor as far as the attack reaches, so nobody is hit by nothing.
func _draw_approach(f: FighterState, from: float) -> void:
	var a := f.attack
	var reach := a.box.end.x / 1000.0
	for i in 5:
		var up := smoothstep(0.0, 4.0, f.frame - 1 - i * (a.startup - 5) / 4.0)
		var sunk := smoothstep(0.0, 8.0, f.frame - a.startup - a.active)
		var art: Vector2 = _columns[i].get_meta(&"size") * COLUMN_SCALE * 0.55
		_show(_columns[i], Vector2(from + _side * lerpf(0.8, reach - 0.2, i / 4.0), art.y * (up - sunk - 0.5)), art, float(up > sunk))


func _draw_scene(attack: AttackData, t: int, look: float) -> void:
	_draw_world(smoothstep(0.0, 16.0, t), 0.0, look)
	for i in 5:
		# The first four land with the beats; the forecast is taller than all of them.
		var due: int = attack.beats[i].x if i < attack.beats.size() else SKY
		var grown := clampf((t - due + 7) / 10.0, 0, 1)
		_draw_column(i, grown * (1.0 + 0.35 * sin(grown * PI)))
		_draw_papers(i, (t - due) / 60.0)
	if t >= SKY:
		var fall := smoothstep(attack.cinematic - FALL, attack.cinematic, t)
		var grown := smoothstep(SKY, SKY + 12.0, t)
		_draw_arrow(lerpf(2.75 - 0.15 * sin((t - SKY) * 0.12), 0.7, fall * fall), grown, 1.0)


func _draw_after(look: float) -> void:
	_draw_world(1.0, smoothstep(0.4, 0.9, _after), look)
	for i in 5:
		_draw_column(i, 1.0 - smoothstep(0.2, 0.6, _after))
		_draw_papers(i, _after)
	_draw_arrow(0.7, 1.0, 1.0 - smoothstep(0.35, 0.6, _after))
	_show(_burst, Vector2(_foe.x, 1.1), Vector2.ONE * lerpf(1.0, 4.5, sqrt(clampf(_after / 0.35, 0, 1))), 1.0 - smoothstep(0.1, 0.4, _after))
	_burst.rotation.z = -_after * 3.0


## The slide comes in from Morgan's side and leaves ahead of it.
func _draw_world(arrived: float, gone: float, look: float) -> void:
	var size := ProductionDeployment.WORLD
	_show(_world, Vector2(look * 0.72, ProductionDeployment.WORLD_Y), size, 1.0)
	_world.set_instance_shader_parameter(&"shown_from", gone if _side > 0 else 1.0 - arrived)
	_world.set_instance_shader_parameter(&"shown_to", arrived if _side > 0 else 1.0 - gone)
	_world.visible = arrived > gone


func _draw_column(i: int, grown: float) -> void:
	var art: Vector2 = _columns[i].get_meta(&"size") * COLUMN_SCALE
	_show(_columns[i], Vector2(_foe.x + (i - 2) * SPACING * _side, art.y * (grown - 0.5)), art, 1.0 if grown > 0.0 else 0.0)


## Minutes of the meeting, blown off the table as a column comes through it.
func _draw_papers(i: int, since: float) -> void:
	if since < 0.0 or since > 0.9 or i > 3:
		return
	for n in 3:
		var paper := _papers[i * 3 + n]
		var vel := Vector2((n - 1) * 1.3 + 0.3 * _side, 4.2 + n * 0.5)
		_show(paper, Vector2(_foe.x + (i - 2) * SPACING * _side, 0.4) + vel * since + Vector2(0, -3.2 * since * since),
				Vector2.ONE * 0.34, 1.0 - smoothstep(0.6, 0.9, since))
		paper.rotation.z = n * 2.0 + since * (n * 4.0 - 3.0)


func _draw_arrow(tip: float, grown: float, alpha: float) -> void:
	var size := Vector2(_side, 1) * ARROW * grown
	_show(_arrow, Vector2(_foe.x, _foe.y + tip) - ARROW_TIP * size, size, alpha)


func _show(piece: MeshInstance3D, at: Vector2, size: Vector2, alpha: float) -> void:
	piece.visible = alpha > 0.0 and size.y > 0.0
	piece.position.x = at.x
	piece.position.y = at.y
	piece.scale = Vector3(size.x, maxf(size.y, 0.001), 1)
	if piece != _world:
		piece.set_instance_shader_parameter(&"alpha", alpha)


## `order` is how far in front of the opponent it is drawn. The boardroom really is further away.
func _piece(picture: String, shader: String, order: float) -> MeshInstance3D:
	if not _shaders.has(shader):
		_shaders[shader] = Shader.new()
		_shaders[shader].code = shader
	var art: Texture2D = load(DIR % picture)
	var paint := ShaderMaterial.new()
	paint.shader = _shaders[shader]
	paint.set_shader_parameter(&"art", art)
	var node := MeshInstance3D.new()
	node.mesh = QuadMesh.new()
	node.material_override = paint
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	node.position.z = -2.6 if order == -7.0 else 0.3
	node.sorting_offset = 0.0 if order == -7.0 else order
	node.set_meta(&"size", Vector2(art.get_size()))
	add_child(node)
	_pieces.append(node)
	return node
