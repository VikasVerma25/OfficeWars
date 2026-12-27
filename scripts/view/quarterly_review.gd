class_name QuarterlyReview extends UltimateScene
## Morgan's ultimate. The glasses flash, a colossal boardroom slides in like the next slide, and four gold columns burst
## through the floor, one for each quarter. "Any questions?" There is no time for questions. Then the forecast comes down.
## Timed by the simulation's counters, so it pauses with the fight. Only the last blast runs on after the blow.

const LIFT := 26  ## frames of the freeze: from the glasses to lifting the floor
const RAISE := 36
const QUESTIONS := 92  ## scene frames: Morgan waits for questions,
const WATCH := 116  ## looks at the watch,
const SKY := 138  ## and throws both arms up. The arrow appears.
const FALL := 166  ## it comes down
const TICK := 8  ## frames between two ticks of the clock
const COLUMN_SCALE := 0.0035  ## metres per pixel
const SPACING := 0.78
const ARROW := Vector2(1.75, 2.6)

const RISE := """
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

var _world := _piece(&"world", SLIDE, -7.0)
var _aura_floor := _piece(&"aura_floor", GLOW, -0.8)
var _aura_back := _piece(&"aura_back", GLOW, -0.6)
var _wave := _piece(&"wave_body", GLOW, -0.4)
var _wave_head := _piece(&"wave_head", GLOW, -0.3)
var _face := _piece(&"clock", PAINT, -0.55)
var _hand := _piece(&"hand", PAINT, -0.5)
var _cracks := _piece(&"arrow_impact", PAINT, -0.2)
var _trail := _piece(&"arrow_trail", GLOW, 1.4)
var _arrow := _piece(&"arrow", PAINT, 1.5)
var _columns: Array[MeshInstance3D] = []
var _holes: Array[MeshInstance3D] = []
var _invites: Array[MeshInstance3D] = []


func _init() -> void:
	super("res://assets/characters/project_manager/review/%s.png")
	for i in 5:
		_holes.append(_piece(&"column_break", PAINT, -0.7))
		_columns.append(_piece("column_%d" % (i + 1), RISE, -0.5 + i * 0.01))
	for i in 2:
		_invites.append(_piece(&"invite", PAINT, -0.5))


## Morgan's drawing for this moment, or nothing when the ultimate isn't playing.
func act(sim: CombatSim, i: int) -> StringName:
	var f := sim.fighters[i]
	if f.attack == null or f.attack.id != &"ultimate" or f.data.id != &"project_manager":
		return &""
	if sim.cinematic_by == i:
		var t := sim.cinematic_frame
		if t >= SKY:
			return &"ult_sky" if t < FALL else &"ult_point"
		if t >= QUESTIONS:
			return &"ult_questions" if t < WATCH else &"ult_watch"
		# Lifts every column out of the floor, then presents it.
		for beat in f.attack.beats:
			if t >= beat.x - 7 and t < beat.x:
				return &"ult_lift"
		return &"ult_raise" if t < f.attack.beats[0].x else &"ult_present"
	if f.frame == 0 and sim.hitstop > f.attack.freeze - RAISE:
		return &"ult_glasses" if sim.hitstop > f.attack.freeze - LIFT else &"ult_lift"
	if _was_scene or (_after >= 0.0 and _after < 0.5):
		return &"ult_point"
	return &"ult_raise" if f.frame < f.attack.startup + f.attack.active else &"throw_end"  # dusts off both hands


## Where the camera should be (x, y, distance), or zero to leave it alone. It leans in for the questions,
## then backs away to fit the whole chart.
func camera(sim: CombatSim) -> Vector3:
	if (_was_scene and sim.cinematic_frame > SKY - 6) or (_after >= 0.0 and _after < 0.35):
		return Vector3(_foe.x, 2.05, 7.4)
	if _was_scene and sim.cinematic_frame > QUESTIONS:
		return Vector3(_me.x - _side * 0.35, 1.5, 3.5)
	return Vector3.ZERO


## Returns how dark and how corrupted the arena should look, both 0 to 1.
func draw(delta: float, sim: CombatSim, by: int, views: Array[FighterView], look: float, alpha: float) -> Vector2:
	var live := by >= 0 and sim.fighters[by].data.id == &"project_manager"
	if not _follow(delta, sim, by if live else -1, views):
		return Vector2.ZERO
	if _was_scene:
		_draw_scene(sim.fighters[by].attack, sim.cinematic_frame + alpha, look)
		return Vector2(1, 0)
	if _after >= 0.0:
		_draw_after(look)
		return Vector2.ZERO
	return _draw_approach(sim, sim.fighters[by])


## Before it lands: invites pop up during the freeze, then a wave and a small chart run along the floor as far as the
## attack reaches, so nobody is hit by nothing.
func _draw_approach(sim: CombatSim, f: FighterState) -> Vector2:
	var a := f.attack
	var over := a.startup + a.active
	var passed := float(a.freeze - sim.hitstop) if f.frame == 0 else float(a.freeze + f.frame)
	var sunk := smoothstep(0.0, 8.0, f.frame - over)
	_draw_aura(smoothstep(24.0, 44.0, passed) * (1.0 - sunk))
	for i in 2:
		_draw_invite(i, smoothstep(30.0 + i * 5, 36.0 + i * 5, passed) * (1.0 - sunk))
	var reach := a.box.end.x / 1000.0
	if f.frame > 1:
		_draw_wave(remap(minf(f.frame, over), 1, over, 0.9, reach), float(f.frame), 1.0 - sunk)
	for i in 5:
		var up := smoothstep(0.0, 4.0, f.frame - 1 - i * (a.startup - 5) / 4.0)
		_draw_column(i, _me.x + _side * lerpf(0.8, reach - 0.2, i / 4.0), up - sunk, 0.55)
	return Vector2(float(f.frame < over), 0)


func _draw_scene(attack: AttackData, t: float, look: float) -> void:
	_draw_world(smoothstep(0.0, 18.0, t), 0.0, look)
	var waiting := t >= QUESTIONS and t < SKY
	_draw_aura(0.2 if waiting else 1.0)
	for i in 2:
		_draw_invite(i, 1.0 - smoothstep(12.0, 20.0, t))
	if t < 24:
		_draw_wave(remap(t, 0, 24, attack.box.end.x / 1000.0, 9.0), t, 1.0 - smoothstep(12.0, 24.0, t))
	for i in 5:
		# The first four land with the beats; the forecast is taller than all of them.
		var due: int = attack.beats[i].x if i < attack.beats.size() else SKY + 6
		var grown := clampf((t - due + 7) / 10.0, 0, 1)
		_draw_column(i, _chart_x(i), grown * (1.0 + 0.35 * sin(grown * PI)))
		var since := t - due
		if i < attack.beats.size() and since >= 0 and since < HIT_ENDS[-1]:
			_draw_hit(since)
			_draw_bits(since / 60.0, 1.0, 12)
	if waiting:
		_draw_clock(t)
	if t >= SKY:
		var fall := smoothstep(FALL, attack.cinematic, t)
		_draw_arrow(lerpf(1.95 - 0.12 * sin((t - SKY) * 0.12), 0.05, fall * fall), smoothstep(SKY, SKY + 12.0, t), 1.0, fall)
	_draw_first_blast(t)


func _draw_after(look: float) -> void:
	_draw_world(1.0, smoothstep(0.4, 0.9, _after), look)
	_draw_aura(1.0 - smoothstep(0.0, 0.35, _after))
	var gone := smoothstep(0.35, 0.65, _after)
	for i in 5:
		_draw_column(i, _chart_x(i), 1.0 - gone)
	_draw_arrow(0.05, 1.0, 1.0 - gone, 1.0 - smoothstep(0.0, 0.2, _after))
	var grown := smoothstep(0.0, 0.08, _after)
	_show(_cracks, Vector2(_foe.x, 0.12), Vector2(3.4, 1.7) * lerpf(0.5, 1.0, grown), 1.0 - gone)
	_draw_last_blast()


## The slide comes in from Morgan's side and leaves ahead of it.
func _draw_world(arrived: float, gone: float, look: float) -> void:
	_show(_world, Vector2(look * 0.72, ProductionDeployment.WORLD_Y), ProductionDeployment.WORLD, float(arrived > gone))
	_world.set_instance_shader_parameter(&"shown_from", gone if _side > 0 else 1.0 - arrived)
	_world.set_instance_shader_parameter(&"shown_to", arrived if _side > 0 else 1.0 - gone)


## A clock turning round Morgan. It never sways: it is exactly on time.
func _draw_aura(power: float) -> void:
	_show(_aura_floor, Vector2(_me.x, 0.1), Vector2(3.2, 1.0), power * 0.8)
	_show(_aura_back, Vector2(_me.x, 1.35), Vector2.ONE * lerpf(1.6, 3.0, power), power * 0.6)
	_aura_back.rotation.z = -_clock * 0.6


## Runs along the floor, behind the opponent.
func _draw_wave(length: float, t: float, alpha: float) -> void:
	var from := _me.x + _side * 0.5
	var body := maxf(length - 1.0, 0.1)
	_wave.set_instance_shader_parameter(&"window", Vector4(-t * 0.045, 0, body / 4.3, 1))
	_show(_wave, Vector2(from + _side * body / 2, 0.4), Vector2(_side * body, 1.6), alpha)
	_show(_wave_head, Vector2(from + _side * (length - 0.9), 0.4), Vector2(_side * 1.7, 1.7), alpha)


## Meetings nobody accepted, piling up behind Morgan.
func _draw_invite(i: int, power: float) -> void:
	var at: Vector2 = [Vector2(-1.15, 1.45), Vector2(-1.3, 0.8)][i]
	_show(_invites[i], Vector2(_me.x + at.x * _side, at.y + 0.03 * sin(_clock * 2.0 + i)), Vector2(0.72, 0.54 * power), power)


func _chart_x(i: int) -> float:
	return _foe.x + (i - 2) * SPACING * _side


func _draw_column(i: int, x: float, grown: float, share := 1.0) -> void:
	var art: Texture2D = _paints[StringName("column_%d" % (i + 1))].get_shader_parameter(&"art")
	var size := art.get_size() * COLUMN_SCALE * share
	_show(_columns[i], Vector2(x, size.y * (grown - 0.5)), size, float(grown > 0.0))
	_show(_holes[i], Vector2(x, 0.0), Vector2(1.5, 0.75) * share, clampf(grown * 4.0, 0, 1))


## Beside Morgan, on the side away from the opponent. The hand reaches the top exactly when the time is up.
func _draw_clock(t: float) -> void:
	var at := Vector2(_me.x - _side * 1.15, 1.6)
	var shown := smoothstep(QUESTIONS, QUESTIONS + 8.0, t) * (1.0 - smoothstep(SKY - 4.0, SKY, t))
	_show(_face, at, Vector2.ONE * 0.95 * shown, shown)
	_show(_hand, at, Vector2.ONE * 0.87 * shown, shown)
	_hand.rotation.z = TAU / 12.0 * ceilf((SKY - 4 - t) / TICK)


## `tip` is the height of its point above the floor.
func _draw_arrow(tip: float, grown: float, alpha: float, speed: float) -> void:
	var size := Vector2(_side, 1) * ARROW * grown
	_show(_arrow, Vector2(_foe.x, tip + size.y / 2), size, alpha)
	_show(_trail, Vector2(_foe.x, tip + ARROW.y), Vector2(1.7, 3.6), speed * alpha * 0.8)
