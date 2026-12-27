class_name StageView extends Node3D
## Arena, camera, projectiles, sparks and sounds. Reacts to the simulation and never changes it.

const SOUNDS: Array[StringName] = [&"hit_light", &"hit_heavy", &"block", &"whoosh", &"grab", &"tick",
	&"attach", &"cleared", &"explode", &"place", &"round", &"ko",
	&"meter_full", &"ult_start", &"ult_beam", &"ult_stuck", &"ult_end",
	&"announcer/quarter_1", &"announcer/quarter_2", &"announcer/final_quarter", &"announcer/fight", &"announcer/ko",
	&"announcer/time_up", &"announcer/perfect", &"announcer/you_win", &"announcer/you_lose"]

## The arena track belongs to this arena only: each new arena brings its own.
const MUSIC := {
	&"title": preload("res://assets/audio/music/title.ogg"),
	&"arena": preload("res://assets/audio/music/arena_corner_office.ogg"),
	&"victory": preload("res://assets/audio/music/victory.ogg"),
	&"defeat": preload("res://assets/audio/music/defeat.ogg"),
}

## Soft contact shadow: two triangles, no texture, no shadow map.
const SHADOW := """
shader_type spatial;
render_mode unshaded, shadows_disabled;
uniform vec3 tint : source_color = vec3(0.11, 0.03, 0.13);  // dark plum
instance uniform float opacity = 0.7;
instance uniform float softness = 0.65;  // share of the radius that fades out
void fragment() {
	ALBEDO = tint;
	ALPHA = opacity * (1.0 - smoothstep(1.0 - softness, 1.0, length(UV * 2.0 - 1.0)));
}
"""

## Pictures of what a fighter throws or places: file, size in metres, height above its position.
const SHOTS := {
	&"known_issue": ["developer/known_issue.png", 0.75, 0.36],
	&"sticky_note": ["project_manager/sticky_note.png", 0.42, 0.0],
	&"invite": ["project_manager/invite.png", 0.62, 0.0],
}

var show_boxes := false

var _camera: Camera3D
var _look := Vector2(0, 1.35)
var _distance := 5.5
var _shake := 0.0
var _sparks: Array[CPUParticles3D] = []
var _next_spark := 0
var _clocks: Array[MeshInstance3D] = []  ## Morgan's impact: a clock face struck by its own hands
var _streams: Dictionary[StringName, AudioStream] = {}
var _players: Array[AudioStreamPlayer] = []
var _next_player := 0
var _music := AudioStreamPlayer.new()
var _shots: Array[Node3D] = []
var _boxes: MeshInstance3D
var _office := CornerOffice.new()
var _ultimate := UltimateView.new()
var _mood := Vector2.ZERO  ## how dark and how corrupted the office looks
var _shadows: Array[MeshInstance3D] = []
var _landing: Array[float] = [0.0, 0.0]  ## 1 on touching the floor, then back to 0
var _in_air: Array[bool] = [false, false]
var _feet: Array[float] = [0.0, 0.0]  ## middle of each shadow, from the fighter's position


func _ready() -> void:
	_build_arena()
	add_child(_ultimate)
	_camera = Camera3D.new()
	_camera.fov = 40
	add_child(_camera)
	for i in 4:
		var s := CPUParticles3D.new()
		var mesh := BoxMesh.new()
		mesh.size = Vector3(0.022, 0.2, 0.022)
		mesh.material = _flat(Color.WHITE, true)
		s.mesh = mesh
		s.emitting = false
		s.particle_flag_align_y = true  # streaks point the way they fly
		s.add_child(_burst())
		s.one_shot = true
		s.explosiveness = 1.0
		s.amount = 22
		s.lifetime = 0.35
		s.direction = Vector3(1, 0.4, 0.3)
		s.spread = 65
		s.initial_velocity_min = 3
		s.initial_velocity_max = 9
		s.gravity = Vector3(0, -12, 0)
		s.scale_amount_min = 0.5
		add_child(s)
		_sparks.append(s)
	for i in 3:
		var clock := _picture("project_manager/clock.png", 1.0, 2.0)
		clock.add_child(_picture("project_manager/clock_hands.png", 1.35, 2.1))
		clock.scale = Vector3.ONE * 0.001
		add_child(clock)
		_clocks.append(clock)
	for id in SOUNDS:
		_streams[id] = load("res://assets/audio/%s.wav" % id)
	for i in 12:
		var p := AudioStreamPlayer.new()
		add_child(p)
		_players.append(p)
	add_child(_music)
	AudioServer.set_bus_volume_db(0, -3.0)  # music, voice and a heavy hit together would distort
	if OS.has_feature("web"):
		# Browsers unpack a whole track before playing it. Do it while loading, not when the fight starts.
		for id: StringName in MUSIC:
			AudioServer.register_stream_as_sample(MUSIC[id])
	_boxes = MeshInstance3D.new()
	_boxes.mesh = ImmediateMesh.new()
	_boxes.material_override = _flat(Color.WHITE, true)
	add_child(_boxes)


## Draws one of everything behind the menu, so the first hit of a match doesn't stutter.
func warm_up() -> void:
	for s in _sparks:
		s.position = Vector3(0, 1, 0)
		s.restart()


func play(id: StringName, pitch := 1.0) -> void:
	if not _streams.has(id):
		push_error("No sound '%s'" % id)
		return
	var p := _players[_next_player]
	_next_player = (_next_player + 1) % _players.size()
	p.stream = _streams[id]
	p.pitch_scale = pitch
	p.play()


## Starts a track, or carries on with it if it is already playing.
func music(id: StringName) -> void:
	_music.stream_paused = false
	if _music.stream == MUSIC[id] and _music.playing:
		return
	_music.stream = MUSIC[id]
	_music.volume_db = -9.0 if id == &"arena" else -5.0  # hits and the announcer stay on top
	_music.play()


func pause_music(paused: bool) -> void:
	_music.stream_paused = paused


func spark(at: Vector2i, dir: int, color: Color, strength: float, by := &"") -> void:
	var s := _sparks[_next_spark]
	_next_spark = (_next_spark + 1) % _sparks.size()
	s.position = Vector3(at.x / 1000.0, at.y / 1000.0, 0.35)
	s.direction.x = dir
	s.color = color
	s.scale_amount_max = strength
	s.restart()
	var burst: MeshInstance3D = s.get_child(0)
	burst.visible = by != &"project_manager"
	burst.rotation.z = randf() * TAU
	burst.set_instance_shader_parameter(&"tint", color)
	var pop := create_tween()
	pop.tween_property(burst, ^"scale", Vector3.ONE * strength, 0.07).from(Vector3.ONE * 0.3 * strength)
	pop.tween_property(burst, ^"scale", Vector3.ONE * 0.001, 0.13)
	if not burst.visible:
		_strike_clock(s.position, strength)


func _strike_clock(at: Vector3, strength: float) -> void:
	var clock := _clocks[_next_spark % _clocks.size()]
	clock.position = at
	var hands: Node3D = clock.get_child(0)
	var pop := clock.create_tween()
	pop.tween_property(clock, ^"scale", Vector3.ONE * 0.45 * strength, 0.06).from(Vector3.ONE * 0.2 * strength)
	pop.parallel().tween_property(hands, ^"rotation:z", -PI / 2, 0.16).from(0.0)
	pop.tween_property(clock, ^"scale", Vector3.ONE * 0.001, 0.12)


## A flat picture from a fighter's folder, `size` metres across.
func _picture(file: String, size: float, order: float) -> MeshInstance3D:
	var art: Texture2D = load("res://assets/characters/" + file)
	var quad := QuadMesh.new()
	quad.size = Vector2(art.get_size()) / art.get_width() * size
	var node := MeshInstance3D.new()
	node.mesh = quad
	node.material_override = SpriteFigure.paint(art, false)
	node.sorting_offset = order
	return node


## Star-shaped impact flash, drawn by a shader.
func _burst() -> MeshInstance3D:
	var quad := QuadMesh.new()
	quad.size = Vector2(0.95, 0.95)
	var paint := ShaderMaterial.new()
	paint.shader = Shader.new()
	paint.shader.code = """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, depth_test_disabled;
instance uniform vec4 tint : source_color = vec4(1.0);
void fragment() {
	vec2 p = UV * 2.0 - 1.0;
	float a = atan(p.y, p.x);
	float edge = 0.32 + 0.5 * pow(abs(cos(a * 4.0 + 0.6 * sin(a * 3.0))), 5.0);
	float d = length(p) / edge;
	ALBEDO = mix(vec3(1.0), tint.rgb, smoothstep(0.35, 0.8, d));
	ALPHA = 1.0 - smoothstep(0.85, 1.0, d);
}
"""
	quad.material = paint
	var node := MeshInstance3D.new()
	node.mesh = quad
	node.position.z = 0.4
	node.sorting_offset = 2.0  # above both fighters
	node.scale = Vector3.ONE * 0.001
	return node


func react(e: Dictionary, sim: CombatSim) -> void:
	_office.react(e, sim)


## The drawing a fighter needs at this moment of their ultimate, or nothing.
func act(sim: CombatSim, i: int) -> StringName:
	var by_devin := _ultimate.deployment.act(sim, i)
	return by_devin if by_devin != &"" else _ultimate.review.act(sim, i)


func shake(amount: float) -> void:
	_shake = maxf(_shake, amount)


## `alpha` is how much of the next simulation step has passed.
func draw(delta: float, views: Array[FighterView], sim: CombatSim, alpha: float) -> void:
	var a := views[0].position
	var b := views[1].position
	# Holds still at normal range, so fighters keep their size. Pulls back only when they'd leave the screen.
	var distance := maxf(5.2, (absf(a.x - b.x) + 1.4) / (1.29 * UltimateScene.wider(self)))
	var focus := Vector2(clampf((a.x + b.x) / 2, -4.2, 4.2), 1.3 + maxf(a.y, b.y) * 0.35 + (distance - 5.2) * 0.12 + 0.06)
	var star := sim.ultimate_by()
	if star >= 0 and sim.fighters[star].frame < sim.fighters[star].attack.startup:
		# Push in on whoever is about to unleash it.
		distance = 4.1
		focus = Vector2(views[star].position.x + sim.fighters[star].facing * 0.4, 1.5)
	var close := _ultimate.deployment.camera(sim)
	if close == Vector3.ZERO:
		close = _ultimate.review.camera(sim)
	if close != Vector3.ZERO:
		focus = Vector2(close.x, close.y)
		distance = close.z
	var weight := 1.0 - exp(-9.0 * delta)
	_look = _look.lerp(focus, weight)
	_distance = lerpf(_distance, distance, weight)
	_shake = maxf(_shake - delta * 0.9, 0.0)
	var jolt := Vector2(randf_range(-1, 1), randf_range(-1, 1)) * _shake * _shake * 2.0
	_camera.position = Vector3(_look.x + jolt.x, _look.y + jolt.y, _distance)
	_mood = _mood.lerp(_ultimate.draw(delta, sim, views, _look.x, alpha), 1.0 - exp(-12.0 * delta))
	_office.draw(delta, _look.x, _distance, _mood, sim)
	for i in 2:
		views[i].corrupt(_mood.y * 0.4 if star == 1 - i else 0.0, Hud.energy(sim.fighters[1 - i]))
		_ground(i, views[i], delta)
	_draw_projectiles(delta, sim)
	_draw_boxes(sim)


## The shadow follows the feet, spreads and fades with height, and tightens for a moment on landing.
func _ground(i: int, view: FighterView, delta: float) -> void:
	var height := view.height()
	var in_air := height > 0.05
	_landing[i] = 1.0 if _in_air[i] and not in_air else move_toward(_landing[i], 0.0, delta * 5.0)
	_in_air[i] = in_air
	var away := clampf(height / 1.6, 0.0, 1.0)
	var feet := view.footprint()
	var lying := view.fighter.state in [FighterState.S.KNOCKDOWN, FighterState.S.KO]
	var size := Vector3(feet.y * 1.5 * (1.0 + 0.3 * away), 1, 0.36 if lying else 0.5) * (1.0 - 0.15 * _landing[i])
	var shadow := _shadows[i]
	var weight := 1.0 - exp(-22.0 * delta)
	_feet[i] = lerpf(_feet[i], feet.x, weight)
	shadow.position = Vector3(view.position.x + _feet[i], 0.0, 0.2)
	shadow.scale = shadow.scale.lerp(size, weight)
	shadow.set_instance_shader_parameter(&"opacity", lerpf(0.7, 0.25, away) + 0.2 * _landing[i])
	shadow.set_instance_shader_parameter(&"softness", lerpf(0.65, 1.0, away))


func _draw_projectiles(delta: float, sim: CombatSim) -> void:
	var found: Array[Array] = [[], []]
	for p in sim.projectiles:
		found[p.owner].append(p)
	while _shots.size() < 2 * maxi(maxi(found[0].size(), found[1].size()), 1):
		_shots.append(null)
	for slot in _shots.size():  # the fighters take turns: 0, 1, 0, 1...
		var i := slot % 2
		@warning_ignore("integer_division")
		var p: CombatSim.Projectile = found[i][slot / 2] if slot / 2 < found[i].size() else null
		if _shots[slot] and (p == null or _shots[slot].get_meta(&"id") != p.data.id):
			_shots[slot].queue_free()
			_shots[slot] = null
		if p == null:
			continue
		if _shots[slot] == null:
			_shots[slot] = _projectile(p.data.id, sim.fighters[i].data.alternate)
		var node := _shots[slot]
		node.position = Vector3(p.pos.x / 1000.0, p.pos.y / 1000.0, 0.1)
		if p.data.velocity.x != 0:
			node.rotation.z -= delta * 13.0 * p.facing
			continue
		var armed := p.age >= p.data.arm_frames
		node.scale = Vector3.ONE * (1.0 + 0.06 * sin(p.age * 0.35 + slot) if armed else 0.55)
		if p.data.id == &"invite":  # nobody should have to read a mirrored calendar
			node.rotation.z = sin(p.age * 0.07 + slot) * 0.1
			node.position.y += sin(p.age * 0.09 + slot) * 0.04
		else:
			node.scale.x *= p.facing


func _projectile(id: StringName, alternate: bool) -> Node3D:
	var node := Node3D.new()
	node.set_meta(&"id", id)
	add_child(node)
	if not SHOTS.has(id):
		push_error("No view for projectile '%s'" % id)
		_block(node, Vector3.ONE * 0.5, Vector3.ZERO, Color.MAGENTA, true)
		return node
	var picture := Sprite3D.new()
	picture.texture = load("res://assets/characters/" + SHOTS[id][0])
	picture.material_override = SpriteFigure.paint(picture.texture, alternate)
	picture.pixel_size = SHOTS[id][1] / picture.texture.get_width()
	picture.position = Vector3(0, SHOTS[id][2], 0.3)
	node.add_child(picture)
	return node


## Red = attack, blue = can be hit. Toggled with H.
func _draw_boxes(sim: CombatSim) -> void:
	var mesh: ImmediateMesh = _boxes.mesh
	mesh.clear_surfaces()
	if not show_boxes:
		return
	mesh.surface_begin(Mesh.PRIMITIVE_LINES)
	for f in sim.fighters:
		_outline(mesh, f.hurtbox(), Color(0.3, 0.6, 1))
		if f.is_active() and f.attack.hit:
			_outline(mesh, f.hitbox(), Color(1, 0.1, 0.1))
	for p in sim.projectiles:
		_outline(mesh, p.box(), Color(1, 0.1, 0.1))
	mesh.surface_end()


func _outline(mesh: ImmediateMesh, box: Rect2i, color: Color) -> void:
	var lo := Vector2(box.position) / 1000.0
	var hi := Vector2(box.end) / 1000.0
	var c := [Vector3(lo.x, lo.y, 0.5), Vector3(hi.x, lo.y, 0.5), Vector3(hi.x, hi.y, 0.5), Vector3(lo.x, hi.y, 0.5)]
	for i in 4:
		for v: Vector3 in [c[i], c[(i + 1) % 4]]:
			mesh.surface_set_color(color)
			mesh.surface_add_vertex(v)


func _build_arena() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.09, 0.08, 0.15)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.6, 0.62, 0.85)
	env.ambient_light_energy = 0.55
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	var world := WorldEnvironment.new()
	world.environment = env
	add_child(world)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-38, 32, 0)
	sun.light_color = Color(1, 0.9, 0.8)
	sun.light_energy = 0.6
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 20
	add_child(sun)
	var sunset := DirectionalLight3D.new()
	sunset.rotation_degrees = Vector3(-25, 165, 0)
	sunset.light_color = Color(1, 0.5, 0.25)
	sunset.light_energy = 0.7
	add_child(sunset)

	add_child(_office)
	var floor_quad := QuadMesh.new()
	floor_quad.orientation = PlaneMesh.FACE_Y
	floor_quad.size = Vector2(2, 2)
	var dark := ShaderMaterial.new()
	dark.shader = Shader.new()
	dark.shader.code = SHADOW
	floor_quad.material = dark
	for n in 2:
		var shadow := MeshInstance3D.new()
		shadow.mesh = floor_quad
		shadow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		shadow.sorting_offset = -1.0  # behind both fighters
		add_child(shadow)
		_shadows.append(shadow)


func _block(parent: Node3D, size: Vector3, at: Vector3, color: Color, unlit := false) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = _flat(color, unlit)
	var node := MeshInstance3D.new()
	node.mesh = mesh
	node.position = at
	parent.add_child(node)


func _flat(color: Color, unlit: bool) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.9
	if unlit:
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.vertex_color_use_as_albedo = color == Color.WHITE
	return m
