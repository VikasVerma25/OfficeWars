class_name UltimateScene extends Node3D
## What every drawn ultimate needs: pictures that load before they are wanted, light, hits, and the last explosion.
## Each fighter's scene extends this and draws its own world: see ProductionDeployment and QuarterlyReview.

const WORLD := Vector2(14.5, 8.16)  ## metres, on a 16:9 screen
const WORLD_Y := 1.6
const HORIZON := 0.06  ## share of its height below the middle
const HIT_ENDS: Array[int] = [2, 5, 9, 13, 17, 20]  ## frames after a beat
const BLAST_STARTS: Array[int] = [162, 170, 177]  ## scene frames; the fourth picture is the blow itself
const BLAST_ENDS: Array[float] = [0.1, 0.21, 0.33, 0.47, 0.65]  ## seconds after the blow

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

var _shaders := {}
var _paints := {}  ## one material per picture
var _waiting: Array[Array] = []  ## pictures still to load: one per frame behind the title, so the game opens sooner
var _pieces: Array[MeshInstance3D] = []
var _dir: String
var _hit := _piece(&"hit_01", GLOW, 2.0)
var _blast := _piece(&"blast_01", GLOW, 2.2)
var _ring := _piece(&"shockwave", GLOW, 2.1)
var _bits: Array[MeshInstance3D] = []

var _was_scene := false
var _after := -1.0  ## seconds since the final blow, or -1
var _me := Vector3.ZERO
var _foe := Vector3.ZERO  ## where the opponent stood, once the blow has thrown them away
var _side := 1.0
var _clock := 0.0


func _init(dir: String) -> void:
	_dir = dir
	for i in 24:
		_bits.append(_piece(&"bits", GLOW, 2.3))
		_bits[i].set_instance_shader_parameter(&"window", Vector4(i % 4 * 0.25, i / 4 % 4 * 0.25, 0.25, 0.25))
	for i in 6:
		_material("hit_0%d" % (i + 1), GLOW)
	for i in 8:
		_material("blast_0%d" % (i + 1), GLOW)


func _process(_delta: float) -> void:
	if _waiting:
		_load_next()


func _load_next() -> void:
	var next: Array = _waiting.pop_back()
	next[0].set_shader_parameter(next[1], load(_dir % next[2]))


## Everything at once but tiny, so nothing has to be prepared in the middle of a fight.
func warm_up(on: bool) -> void:
	for piece in _pieces:
		_show(piece, Vector2(0, 1.2), Vector2.ONE * 0.01, 1.0 if on else 0.0)


## Hides everything, then keeps track of both fighters and of the moment after the blow. `by` is -1 while this fighter's
## ultimate isn't playing. False when there is nothing to draw.
func _follow(delta: float, sim: CombatSim, by: int, views: Array[FighterView]) -> bool:
	_clock += delta
	for piece in _pieces:
		piece.visible = false
	var scene := by >= 0 and sim.cinematic_by == by
	if _was_scene and not scene:
		_after = 0.0
	elif _after >= 0.0:
		_after += delta
	if _after > 1.2 or sim.phase == CombatSim.Phase.INTRO:
		_after = -1.0
	_was_scene = scene
	if by < 0 and _after < 0.0:
		return false
	while _waiting:  # someone was very quick
		_load_next()
	if by >= 0:
		_side = sim.fighters[by].facing
		_me = views[by].position
		if _after < 0.0:
			_foe = views[1 - by].position
	return true


## How much wider than 16:9 the screen is.
static func wider(node: Node) -> float:
	return node.get_viewport().get_visible_rect().size.aspect() * 9.0 / 16.0


## Grows with the screen around its own horizon, so the edges never show.
func _show_world(world: MeshInstance3D, x: float, alpha: float) -> void:
	var more := wider(self)
	_show(world, Vector2(x, WORLD_Y + WORLD.y * HORIZON * (more - 1.0)), WORLD * more, alpha)


func _draw_hit(since: float) -> void:
	var n := 0
	while since >= HIT_ENDS[n]:
		n += 1
	_hit.material_override = _paints[StringName("hit_0%d" % (n + 1))]
	_show(_hit, Vector2(_foe.x, _foe.y + 1.2), Vector2(2.3 * _side, 2.3), 0.85)


## Light gathers on the opponent just before the blow.
func _draw_first_blast(t: float) -> void:
	for i in BLAST_STARTS.size():
		if t >= BLAST_STARTS[i]:
			_draw_blast(i, 1.0)


func _draw_last_blast() -> void:
	for i in BLAST_ENDS.size():
		if _after < BLAST_ENDS[i]:
			_draw_blast(i + 3, 1.0 if i < 4 else 1.0 - smoothstep(BLAST_ENDS[3], BLAST_ENDS[4], _after))
			break
	var spread := clampf(_after / 0.5, 0, 1)
	_show(_ring, Vector2(_foe.x, _foe.y + 1.2), Vector2.ONE * lerpf(1.5, 10.0, sqrt(spread)), 1.0 - spread)
	_draw_bits(_after, 2.4, _bits.size())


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
