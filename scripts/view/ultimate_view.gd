class_name UltimateView extends Node3D
## The world during an ultimate: dimmed or corrupted office, energy wave, chart. Everything follows
## the simulation's frame counters, so it freezes, pauses and ends exactly when the fight does.

const WAVE := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled;
uniform vec4 tint : source_color;
uniform float flow = 0.0;
uniform float reach = 1.0;
uniform float power = 1.0;
float hash(vec2 p) { return fract(sin(dot(p, vec2(41.3, 289.1))) * 43758.5); }
void fragment() {
	vec2 cell = floor(vec2(UV.x * reach * 7.0 - flow, UV.y * 16.0));
	float h = hash(cell);
	float middle = 1.0 - abs(UV.y * 2.0 - 1.0);
	float body = smoothstep(0.25, 0.6, middle + h * 0.5 - 0.2);
	float core = smoothstep(0.55, 1.0, middle) * power;
	ALBEDO = mix(tint.rgb * (0.55 + h * 0.7), vec3(1.0), core * 0.85);
	ALPHA = body * (0.5 + 0.5 * h) * smoothstep(0.0, 0.06, UV.x) * smoothstep(1.0, 0.9, UV.x - h * 0.08);
}
"""
const GOLD := Color(1, 0.8, 0.25)

var _wave := MeshInstance3D.new()
var _wave_paint := ShaderMaterial.new()
var _bars: Array[MeshInstance3D] = []
var _arrow := Node3D.new()
var _warming := 10  ## frames left of drawing everything tiny, so the first ultimate doesn't freeze the game


func _ready() -> void:
	var quad := QuadMesh.new()
	quad.center_offset.x = 0.5
	_wave.mesh = quad
	_wave_paint.shader = Shader.new()
	_wave_paint.shader.code = WAVE
	_wave.material_override = _wave_paint
	_wave.sorting_offset = 1.5
	add_child(_wave)
	for i in 5:
		_bars.append(_solid(self, BoxMesh.new(), GOLD.darkened(i * 0.07)))
	_solid(_arrow, BoxMesh.new(), Color(0.9, 0.1, 0.12)).scale = Vector3(0.35, 1.6, 0.2)
	var tip := _solid(_arrow, PrismMesh.new(), Color(0.9, 0.1, 0.12))
	tip.scale = Vector3(1.0, 0.7, 0.2)
	tip.position.y = -1.1
	tip.rotation.z = PI
	add_child(_arrow)


## Returns how dark and how corrupted the office should look, both 0 to 1.
func draw(sim: CombatSim, views: Array[FighterView]) -> Vector2:
	var by := sim.ultimate_by()
	_wave.visible = false
	_arrow.visible = false
	for b in _bars:
		b.visible = false
	if _warming > 0:
		_warming -= 1
		for part: Node3D in [_wave, _arrow] + _bars:
			part.visible = true
			part.position = Vector3(0, 1.2, 1)
			part.scale = Vector3.ONE * 0.01
		return Vector2.ZERO
	_arrow.scale = Vector3.ONE
	if by < 0:
		return Vector2.ZERO
	var f := sim.fighters[by]
	var scene := sim.cinematic_by == by
	if not scene and f.frame >= f.attack.startup + f.attack.active:
		return Vector2.ZERO
	var me := views[by].position
	var foe := views[1 - by].position
	match f.data.id:
		&"developer":
			return _deployment(sim, f, scene, me, foe)
		&"project_manager":
			return _review(sim, f, scene, foe)
	push_error("No ultimate scene for '%s'" % f.data.id)
	return Vector2(1, 0)


## A wave of code that stalls while the progress bar sticks at 99%.
func _deployment(sim: CombatSim, f: FighterState, scene: bool, me: Vector3, foe: Vector3) -> Vector2:
	if f.frame < f.attack.startup - 3:
		return Vector2(1, 0)
	var last_beat := f.attack.beats[-1].x
	var stuck := scene and sim.cinematic_frame > last_beat + 6
	var time := f.frame + mini(sim.cinematic_frame, last_beat + 6) if scene else f.frame
	var reach := absf(foe.x - me.x) + 0.3
	if not scene:
		reach = remap(f.frame, f.attack.startup - 3, f.attack.startup + f.attack.active, 0.6, f.attack.box.end.x / 1000.0)
	_wave.visible = true
	_wave.position = Vector3(me.x + f.facing * 0.35, 1.15 + (foe.y * 0.5 if scene else 0.0), 0.5)
	_wave.scale = Vector3(f.facing * reach, 0.7 if stuck else 1.7 + 0.15 * sin(time * 0.6), 1)
	_wave_paint.set_shader_parameter(&"tint", Color(1, 0.33, 0.1) if f.data.alternate else Color(0.05, 0.95, 0.8))
	_wave_paint.set_shader_parameter(&"flow", time * 0.9)
	_wave_paint.set_shader_parameter(&"reach", reach)
	_wave_paint.set_shader_parameter(&"power", 0.3 if stuck else 1.0)
	return Vector2(1, clampf(sim.cinematic_frame / 60.0, 0, 1) if scene else 0.0)


## A bar chart grows out of the floor each beat, then the red arrow lands on the opponent.
func _review(sim: CombatSim, f: FighterState, scene: bool, foe: Vector3) -> Vector2:
	if not scene:
		return Vector2(1, 0)
	var t := sim.cinematic_frame
	for i in 5:
		var grown := smoothstep(0.0, 10.0, t - i * 20.0)
		var height: float = [0.7, 1.2, 1.7, 2.3, 3.0][i] * grown
		_bars[i].visible = grown > 0.0
		_bars[i].scale = Vector3(0.55, maxf(height, 0.01), 0.4)
		_bars[i].position = Vector3(foe.x + (i - 2) * 0.72 * f.facing, height / 2, -0.8)
	var fall := smoothstep(f.attack.cinematic - 14.0, f.attack.cinematic, t)
	_arrow.visible = t > f.attack.cinematic - 45
	_arrow.position = Vector3(foe.x, lerpf(4.0, 2.2, fall * fall) + foe.y, 0.45)
	return Vector2(1, 0)


func _solid(parent: Node3D, mesh: PrimitiveMesh, color: Color) -> MeshInstance3D:
	var paint := StandardMaterial3D.new()
	paint.albedo_color = color
	paint.emission_enabled = true
	paint.emission = color * 0.1
	mesh.material = paint
	var node := MeshInstance3D.new()
	node.mesh = mesh
	parent.add_child(node)
	return node
