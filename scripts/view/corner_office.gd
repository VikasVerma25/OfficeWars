class_name CornerOffice extends Node3D
## The sunset office behind the fight, and everything in it that moves. It reacts to the simulation and never changes it.
## Every reaction needs a cause in the fight and a place in the painting. See docs/ARENAS.md.

const S := FighterState.S
const DIR := "res://assets/art/corner_office/%s.png"
## Wide enough to fill the view at the furthest zoom and camera position.
const WIDTH := 17.0
const ART := Vector2(1672, 941)  ## places below are pixels in arena.jpg
const PX := ART.x / WIDTH
const DEPTH := 3.0  ## metres behind the fighters

const WALL := """
shader_type spatial;
render_mode unshaded, shadows_disabled;
uniform sampler2D art : source_color, filter_linear_mipmap;
uniform sampler2D masks : filter_linear;  // red: sky, green: glass, blue: leaves
uniform sampler2D behind : source_color, filter_linear;  // the same painting without leaves
uniform float dark = 0.0;
uniform float corruption = 0.0;
uniform vec4 push = vec4(0.0);  // how far each of the four plants is bent, left to right
float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9, 78.2))) * 43758.5); }
void fragment() {
	vec2 uv = UV;
	uv.x += (hash(vec2(floor(UV.y * 36.0), floor(TIME * 2.0))) - 0.5) * 0.08 * corruption;
	// Only the leaves move: each plant leans from its pot, most at the tips, over a painting without leaves.
	vec3 plant = uv.x < 0.19 ? vec3(push.x, 0.528, 0.16) : uv.x < 0.5 ? vec3(push.y, 0.608, 0.09)
			: uv.x < 0.85 ? vec3(push.z, 0.608, 0.1) : vec3(push.w, 0.338, 0.045);  // push, pot, height
	float up = clamp((plant.y - uv.y) / plant.z, 0.0, 1.0);
	float sway = sin(TIME * 1.5 + uv.x * 60.0 + uv.y * 35.0) * 0.0016;
	vec2 leaf = vec2(uv.x - up * (sway + plant.x), uv.y);
	vec3 room = mix(texture(art, uv).rgb, texture(behind, uv).rgb, smoothstep(0.0, 0.3, texture(masks, uv).b));
	vec3 c = mix(room, texture(art, leaf).rgb, texture(masks, leaf).b) * vec3(0.8, 0.8, 0.86);
	// Blocks of the office lose their texture. Changes slowly: fast full-screen flicker is unsafe.
	if (hash(floor(UV * vec2(32.0, 18.0)) + floor(TIME * 1.5)) < corruption * 0.4) {
		c = mod(floor(UV.x * 128.0) + floor(UV.y * 72.0), 2.0) < 1.0 ? vec3(0.02) : vec3(0.5, 0.0, 0.45);
	}
	ALBEDO = c * mix(1.0, 0.28, dark);
}
"""
const PROP := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled;
uniform sampler2D art : source_color, filter_linear_mipmap;
uniform sampler2D masks : filter_linear;
uniform vec3 inside = vec3(0.0);  // the mask that hides it: sky or glass
uniform vec2 wall;  // middle of the painting
uniform vec2 wall_size;
uniform float dark = 0.0;
instance uniform float alpha = 1.0;
varying vec2 at;
void vertex() {
	at = ((MODEL_MATRIX * vec4(VERTEX, 1.0)).xy - wall) / wall_size * vec2(1.0, -1.0) + 0.5;
}
void fragment() {
	vec4 c = texture(art, UV);
	ALBEDO = c.rgb * vec3(0.8, 0.8, 0.86) * mix(1.0, 0.28, dark);
	ALPHA = c.a * alpha * (inside == vec3(0.0) ? 1.0 : dot(texture(masks, at).rgb, inside));
}
"""
const SKY := Vector3(1, 0, 0)
const GLASS := Vector3(0, 1, 0)
const ALPHA := ^"instance_shader_parameters/alpha"

const MUG := Vector2(585, 579)  ## both stand on the window sill
const DUCK := Vector2(1062, 579)
const PANES: Array[Vector2] = [Vector2(408, 310), Vector2(587, 345), Vector2(838, 345), Vector2(1085, 345), Vector2(1290, 335)]
## Dark windows in the painted towers.
const OFFICES: Array[Vector2] = [Vector2(393, 392), Vector2(499, 460), Vector2(905, 508), Vector2(1112, 404), Vector2(1120, 470),
	Vector2(1275, 400), Vector2(408, 380), Vector2(930, 470), Vector2(1124, 380), Vector2(1160, 420)]
const FLOOR_Y := 738.0  ## the painted floor under the fighters' feet
const NEAR := 230.0  ## how close a blow must be to disturb something

## Paper, leaves and glass that fly, flutter down and fade.
class Bit:
	var node: MeshInstance3D
	var vel := Vector2.ZERO
	var spin := 0.0
	var floor_y := 0.0
	var fall := 1.0  ## fastest it can drop, in metres per second
	var age := 99.0

const BIT_LIFE := 3.5

var _wall := MeshInstance3D.new()
var _paint := ShaderMaterial.new()
var _prop_shader := Shader.new()
var _materials: Dictionary[String, ShaderMaterial] = {}
var _tweens: Dictionary[Node3D, Tween] = {}
var _once: Array[MeshInstance3D] = []  ## hidden until something happens
var _warming := 10  ## frames of drawing everything unseen, so the first reaction doesn't stutter
var _time := 0.0
var _camera := Vector2(0, 5.2)  ## sideways position, distance

var _push := Vector4.ZERO
var _push_speed := Vector4.ZERO
var _lights: Array[MeshInstance3D] = []
var _clouds: Array[MeshInstance3D] = []
var _steam: Array[MeshInstance3D] = []
var _plane: MeshInstance3D
var _plane_x := 0.0
var _birds: Array[MeshInstance3D] = []
var _birds_x := 0.0
var _glints: Array[MeshInstance3D] = []
var _mug: MeshInstance3D
var _splash: MeshInstance3D
var _puddle: MeshInstance3D
var _duck: MeshInstance3D
var _dust: Array[MeshInstance3D] = []
var _ring: MeshInstance3D
var _floor_cracks: Array[MeshInstance3D] = []
var _next_crack := 0
var _cracks: Array[MeshInstance3D] = []
var _branches: Array[MeshInstance3D] = []
var _damage: Array[int] = [0, 0, 0, 0, 0]  ## blows each window pane has taken this match
var _notes: Array[Bit] = []
var _papers: Array[Bit] = []
var _leaves: Array[Bit] = []
var _shards: Array[Bit] = []
var _spilled := false
var _pinned: Array[bool] = [false, false]
var _crashing: Array[bool] = [false, false]  ## falling from an ultimate or a K.O.
var _wall_rest := 0.0


func _ready() -> void:
	_prop_shader.code = PROP
	var quad := QuadMesh.new()
	quad.size = ART / PX
	_paint.shader = Shader.new()
	_paint.shader.code = WALL
	_paint.set_shader_parameter(&"art", load("res://assets/art/arena.jpg"))
	_paint.set_shader_parameter(&"masks", load(DIR % "masks"))
	_paint.set_shader_parameter(&"behind", load("res://assets/art/corner_office/behind_plants.jpg"))
	quad.material = _paint
	_wall.mesh = quad
	# The painted floor meets its wall 69% of the way down: put that line at floor height.
	_wall.position = Vector3(0, quad.size.y * 0.19, -DEPTH)
	add_child(_wall)

	for i in 2:
		_clouds.append(_prop("sunset_cloud_wisp", Vector2.ZERO, 260, Vector2(0.5, 0.5), SKY))
	_plane = _prop("airliner", Vector2(-200, 0), 70, Vector2(0.5, 0.5), SKY)
	for i in 3:
		_birds.append(_prop("distant_bird", Vector2(-200, 0), [26, 20, 17][i], Vector2(0.5, 0.5), GLASS))  # nearer than the towers
		_birds[i].sorting_offset = -0.4
	_birds_x = 3000.0
	_plane_x = -900.0
	for i in OFFICES.size():
		_lights.append(_prop("tower_window_warm" if i < 6 else "tower_window_cool", OFFICES[i], 7, Vector2(0.5, 0.5)))
	_mug = _prop("coffee_mug", MUG, 36, Vector2(0.05, 1))
	for at: Vector2 in [MUG + Vector2(15, -31), Vector2(108, 505)]:  # ours, and the one painted on the desk
		_steam.append(_prop("coffee_steam", at, 19, Vector2(0.5, 1)))
	_duck = _prop("executive_duck", DUCK, 40, Vector2(0.5, 1))

	for pane in PANES:
		_glints.append(_hidden(_prop("window_glint", pane, 220, Vector2(0.5, 0.5), GLASS)))
		_cracks.append(_hidden(_prop("window_crack_core", pane, 190, Vector2(0.5, 0.5), GLASS)))
		_branches.append(_hidden(_prop("window_crack_branch", pane + Vector2(74, 48), 130, Vector2(0.5, 0.5), GLASS)))
	_splash = _hidden(_prop("coffee_splash", MUG + Vector2(-26, -6), 46, Vector2(0.8, 0.8)))
	_puddle = _hidden(_prop("coffee_puddle", Vector2(562, 664), 86, Vector2(0.5, 0.5)))
	_notes = _bits(["sticky_note_yellow", "sticky_note_magenta", "sticky_note_yellow"], 24, 1.1)
	_papers = _bits(["loose_paper", "folded_paper", "loose_paper"], 38, 0.9)
	_leaves = _bits(["detached_leaf", "detached_leaf"], 20, 0.7)
	_shards = _bits(["glass_shard_wide", "glass_shard_narrow", "glass_shard_narrow"], 16, 6.0)

	# On the floor under the fighters, in metres. Only for things that vanish at once.
	for i in 2:
		_dust.append(_hidden(_prop("dust_puff", Vector2.ZERO, 1.1 * PX, Vector2(0.15, 0.9), Vector3.ZERO, self)))
	_ring = _hidden(_prop("floor_shock_ring", Vector2.ZERO, 2.6 * PX, Vector2(0.5, 0.5), Vector3.ZERO, self))
	_ring.sorting_offset = -1.5  # under the contact shadows
	for puff in _dust:
		puff.sorting_offset = 0.5  # in front of whoever fell
	# Part of the painting: the painted floor moves slower than the fighters, so anything that stays must move with it.
	for i in 3:
		_floor_cracks.append(_hidden(_prop("floor_crack", Vector2.ZERO, 295, Vector2(0.5, 0.5))))


## A picture `width` art pixels wide. `pivot` is the point it turns around, from its top left corner.
func _prop(file: String, at: Vector2, width: float, pivot: Vector2, inside := Vector3.ZERO, parent: Node3D = _wall) -> MeshInstance3D:
	var art: Texture2D = load(DIR % file)
	if not _materials.has(file):
		var material := ShaderMaterial.new()
		material.shader = _prop_shader
		material.set_shader_parameter(&"art", art)
		material.set_shader_parameter(&"masks", load(DIR % "masks"))
		material.set_shader_parameter(&"inside", inside)
		material.set_shader_parameter(&"wall_size", ART / PX)
		_materials[file] = material
	var quad := QuadMesh.new()
	quad.size = Vector2(width, width * art.get_height() / art.get_width()) / PX
	quad.center_offset = Vector3((0.5 - pivot.x) * quad.size.x, (pivot.y - 0.5) * quad.size.y, 0)
	quad.material = _materials[file]
	var node := MeshInstance3D.new()
	node.mesh = quad
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	if inside == SKY:
		node.sorting_offset = -0.5  # beyond the glass and its cracks
	parent.add_child(node)
	_place(node, at)
	_fade(node, 1.0)
	return node


func _hidden(node: MeshInstance3D) -> MeshInstance3D:
	_fade(node, 0.0)
	_once.append(node)
	return node


func _bits(files: Array[String], width: float, fall: float) -> Array[Bit]:
	var made: Array[Bit] = []
	for file in files:
		var bit := Bit.new()
		bit.node = _hidden(_prop(file, Vector2.ZERO, width, Vector2(0.5, 0.5)))
		bit.fall = fall
		made.append(bit)
	return made


func _place(node: Node3D, at: Vector2) -> void:
	node.position = Vector3(at.x - ART.x / 2, ART.y / 2 - at.y, 0) / PX + Vector3(0, 0, 0.02)


func _fade(node: MeshInstance3D, alpha: float) -> void:
	node.set_instance_shader_parameter(&"alpha", alpha)


## Replaces whatever the node was doing.
func _animate(node: MeshInstance3D) -> Tween:
	if _tweens.has(node):
		_tweens[node].kill()
	node.visible = true
	_tweens[node] = create_tween()
	return _tweens[node]


## The spot in the painting behind a fighter, as the camera sees it.
func behind(x: float) -> float:
	var on_wall := _camera.x + (x - _camera.x) * (_camera.y + DEPTH) / _camera.y
	return (on_wall - _wall.position.x) * PX + ART.x / 2


# --- Always moving ----------------------------------------------------------

func draw(delta: float, look: float, distance: float, mood: Vector2, sim: CombatSim) -> void:
	_time += delta
	_camera = Vector2(look, distance)
	# Follows the camera most of the way, which reads as a distant wall.
	_wall.position.x = look * 0.72
	_paint.set_shader_parameter(&"dark", mood.x)
	_paint.set_shader_parameter(&"corruption", mood.y if mood.y > 0.02 else 0.0)  # or a stray block lingers
	for material: ShaderMaterial in _materials.values():
		material.set_shader_parameter(&"dark", mood.x)
		material.set_shader_parameter(&"wall", Vector2(_wall.position.x, _wall.position.y))
	if _warming > 0:
		_warming -= 1
		if _warming == 0:
			for node in _once:
				node.visible = false

	# Bent plants spring back.
	_push_speed += (-_push * 130.0 - _push_speed * 5.0) * minf(delta, 0.03)
	_push += _push_speed * minf(delta, 0.03)
	_paint.set_shader_parameter(&"push", _push)

	for i in _clouds.size():
		var along := fposmod(_time / 150.0 + i * 0.5, 1.0)
		_place(_clouds[i], Vector2(lerpf(150, 1530, along), [215, 312][i]))
		_fade(_clouds[i], 0.4 * smoothstep(0.0, 0.1, along) * smoothstep(1.0, 0.9, along))
	for i in _lights.size():
		# Someone comes back to their desk, someone goes home. Each on its own slow cycle.
		var cycle := fposmod(_time + i * 7.3, 13.0 + i * 1.7) / (13.0 + i * 1.7)
		_fade(_lights[i], 0.9 * smoothstep(0.3, 0.33, cycle) * smoothstep(0.95, 0.92, cycle))
	for i in _steam.size():
		var rise := fposmod(_time / 2.2 + i * 0.4, 1.0)
		_place(_steam[i], [MUG + Vector2(15, -31), Vector2(108, 505)][i] + Vector2(sin(_time * 1.3) * 2.0, -14.0 * rise))
		_fade(_steam[i], 0.0 if i == 0 and _spilled else 0.55 * sin(rise * PI))
	# Low enough to be seen under the health bars.
	_plane_x = _plane_x + delta * 80.0 if _plane_x < ART.x + 100 else -randf_range(3600, 6400)
	_place(_plane, Vector2(_plane_x, 352 - _plane_x * 0.012))
	_birds_x = _birds_x + delta * 130.0 if _birds_x < ART.x + 100 else -randf_range(2300, 4500)
	for i in _birds.size():
		_place(_birds[i], Vector2(_birds_x - [0, 38, 66][i], 352 + [0, 14, -9][i] + sin(_time * 2.0 + i) * 3.0))
		_birds[i].scale.y = 0.85 + 0.3 * sin(_time * 9.0 + i * 1.7)

	for bits: Array[Bit] in [_notes, _papers, _leaves, _shards]:
		for bit in bits:
			_fly(bit, delta)
	_wall_rest = maxf(_wall_rest - delta, 0.0)
	for i in 2:
		var f := sim.fighters[i]
		var pinned := absi(f.pos.x) == CombatSim.WALL
		if pinned and not _pinned[i] and f.state in [S.LAUNCHED, S.HITSTUN]:
			_hit_wall(signi(f.pos.x))
		_pinned[i] = pinned


func _fly(bit: Bit, delta: float) -> void:
	if bit.age >= BIT_LIFE:
		return
	bit.age += delta
	bit.node.visible = bit.age < BIT_LIFE
	_fade(bit.node, clampf((BIT_LIFE - bit.age) / 0.8, 0.0, 1.0))
	if bit.node.position.y <= bit.floor_y:
		bit.node.scale = Vector3(1, 0.45, 1)  # lying on the floor
		return
	bit.vel.x *= exp(-1.2 * delta)
	bit.vel.y = maxf(bit.vel.y - 6.0 * delta, -bit.fall)
	bit.node.position += Vector3(bit.vel.x, bit.vel.y, 0) * delta
	bit.node.rotation.z += bit.spin * delta
	bit.node.scale.x = 0.35 + 0.65 * absf(cos(bit.age * 4.0))


func _throw(bits: Array[Bit], count: int, from: Vector2, dir: float) -> void:
	for i in count:
		var bit := bits[i]
		_place(bit.node, from + Vector2(i * 26 - 20, i * 17 % 30))
		bit.vel = Vector2(dir * randf_range(0.5, 1.7), randf_range(1.2, 2.4))
		bit.spin = randf_range(-4, 4)
		bit.floor_y = (ART.y / 2 - randf_range(668, 730)) / PX
		bit.age = 0.0


# --- Reactions --------------------------------------------------------------

func react(e: Dictionary, sim: CombatSim) -> void:
	var i: int = e.who
	match e.type:
		&"round_start":
			if sim.fighters[0].wins + sim.fighters[1].wins == 0:
				_tidy_up()
			for n in _glints.size():
				var sweep := _animate(_glints[n])
				_place(_glints[n], PANES[n] - Vector2(60, 0))
				_fade(_glints[n], 0.0)
				sweep.tween_interval(n * 0.12)
				sweep.tween_property(_glints[n], ALPHA, 0.5, 0.3)
				sweep.parallel().tween_property(_glints[n], ^"position:x", 120.0 / PX, 0.8).as_relative()
				sweep.parallel().tween_property(_glints[n], ALPHA, 0.0, 0.4).set_delay(0.4)
		&"hit":
			var f := sim.fighters[i]
			if e.heavy:
				_rattle(behind(f.pos.x / 1000.0))
				if absi(f.pos.x) == CombatSim.WALL:
					_hit_wall(signi(f.pos.x))
			if e.combo == 5:
				_hop()
		&"land":
			if sim.fighters[i].state in [S.KNOCKDOWN, S.KO]:
				_slam(sim.fighters[i].pos.x / 1000.0, _crashing[i])
				_crashing[i] = false
		&"ultimate_end":
			_crashing[1 - i] = true
			_crack_window(behind(sim.fighters[1 - i].pos.x / 1000.0))
			_birds_x = 0.0 if _birds_x < 0.0 or _birds_x > ART.x else _birds_x  # startled
		&"round_end":
			if e.ko and i >= 0:
				_crashing[1 - i] = true
				_hop()


## A body hits the floor.
func _slam(x: float, crash: bool) -> void:
	for n in 2:
		var side := 1.0 if n else -1.0
		var puff := _animate(_dust[n]).set_parallel()
		_dust[n].position = Vector3(x + side * 0.7, -0.05, 0.05)
		_dust[n].scale = Vector3(side, 1, 1) * 0.4
		_fade(_dust[n], 0.95)
		puff.tween_property(_dust[n], ^"scale", Vector3(side, 1, 1) * 1.25, 0.55).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
		puff.tween_property(_dust[n], ^"position:x", side * 0.4, 0.55).as_relative()
		puff.tween_property(_dust[n], ALPHA, 0.0, 0.45).set_delay(0.1)
	var spread := _animate(_ring).set_parallel()
	_ring.position = Vector3(x, 0, 0.05)
	_ring.scale = Vector3.ONE * 0.3
	_fade(_ring, 1.0)
	spread.tween_property(_ring, ^"scale", Vector3.ONE * (1.7 if crash else 1.2), 0.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	spread.tween_property(_ring, ALPHA, 0.0, 0.4).set_delay(0.1)
	if crash:
		var crack := _floor_cracks[_next_crack]
		_next_crack = (_next_crack + 1) % _floor_cracks.size()
		_place(crack, Vector2(behind(x), FLOOR_Y))
		_appear(crack, 0.85)
	var spot := behind(x)
	_rattle(spot)
	if absf(spot - MUG.x) < NEAR and not _spilled:
		_spill()


func _hit_wall(side: int) -> void:
	if _wall_rest > 0.0:
		return
	_wall_rest = 0.6
	if side < 0:
		_push_speed += Vector4(-0.1, -0.14, 0, 0)
		_throw(_notes, 3, Vector2(320, 400), 1.0)
		_throw(_leaves, 1, Vector2(480, 530), 1.0)
	else:
		_push_speed += Vector4(0, 0, 0.14, 0.1)
		_throw(_papers, 3, Vector2(1312, 492), -1.0)
		_throw(_leaves, 1, Vector2(1190, 520), -1.0)


func _rattle(spot: float) -> void:
	for node: MeshInstance3D in [_mug, _duck]:
		var home := MUG.x if node == _mug else DUCK.x
		if absf(spot - home) > NEAR or (node == _mug and _spilled):
			continue
		var shake := _animate(node)
		for angle: float in [0.14, -0.1, 0.06, 0.0]:
			shake.tween_property(node, ^"rotation:z", angle, 0.07)


func _hop() -> void:
	var hop := _animate(_duck)
	_place(_duck, DUCK)
	hop.tween_property(_duck, ^"scale:y", 0.75, 0.1)
	hop.tween_property(_duck, ^"scale:y", 1.0, 0.08)
	hop.parallel().tween_property(_duck, ^"position:y", 0.2, 0.16).as_relative().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	hop.parallel().tween_property(_duck, ^"rotation:z", 0.2, 0.16)
	hop.tween_property(_duck, ^"position:y", -0.2, 0.16).as_relative().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	hop.parallel().tween_property(_duck, ^"rotation:z", 0.0, 0.16)


func _spill() -> void:
	_spilled = true
	_animate(_mug).tween_property(_mug, ^"rotation:z", 1.5, 0.3).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_QUAD)
	var pour := _animate(_splash)
	_splash.scale = Vector3.ONE * 0.3
	_fade(_splash, 0.0)
	pour.tween_interval(0.25)
	pour.tween_property(_splash, ALPHA, 0.9, 0.05)
	pour.parallel().tween_property(_splash, ^"scale", Vector3.ONE * 1.1, 0.2)
	pour.tween_property(_splash, ALPHA, 0.0, 0.25)
	pour.tween_callback(_appear.bind(_puddle, 0.9))


func _crack_window(spot: float) -> void:
	var pane := 0
	for n in PANES.size():
		if absf(PANES[n].x - spot) < absf(PANES[pane].x - spot):
			pane = n
	_damage[pane] += 1
	if _damage[pane] == 1:
		_appear(_cracks[pane], 1.0)
	elif _damage[pane] == 2:
		_appear(_branches[pane], 1.0)
	else:
		return
	_throw(_shards, 3, PANES[pane], 1.0 if spot > PANES[pane].x else -1.0)


## Damage that stays until the match is over.
func _appear(node: MeshInstance3D, alpha: float) -> void:
	var grow := _animate(node).set_parallel()
	node.scale = Vector3.ONE * 0.3
	_fade(node, 0.0)
	grow.tween_property(node, ^"scale", Vector3.ONE, 0.14)
	grow.tween_property(node, ALPHA, alpha, 0.1)


func _tidy_up() -> void:
	for tween: Tween in _tweens.values():
		tween.kill()
	if _warming == 0:
		for node in _once:
			node.visible = false
	for bits: Array[Bit] in [_notes, _papers, _leaves, _shards]:
		for bit in bits:
			bit.age = BIT_LIFE
	for node: MeshInstance3D in [_mug, _duck]:
		node.rotation = Vector3.ZERO
		node.scale = Vector3.ONE
	_place(_duck, DUCK)
	_damage.fill(0)
	_spilled = false
	_crashing.fill(false)
