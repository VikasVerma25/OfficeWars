class_name SpriteFigure extends MeshInstance3D
## Drawn fighter: one full-body picture per pose, moved by leaning, squashing, tumbling and after-images.
## The drawing tables and _motion() here are Devin's. Every other fighter overrides them: see MorganFigure.
## Pictures share a 900x640 canvas at 215 px per metre, feet at (450, 590), facing right.

const S := FighterState.S
const DIR := "res://assets/characters/%s/"
const PX_PER_METRE := 215.0
const PROFILE_METRE := 260.0  ## canvas pixels for each metre of height in docs/characters: sets how tall fighters are beside each other
const CANVAS := Vector2(900, 640)
const FEET_Y := 590.0
const WAIST := 0.85  ## metres; airborne fighters tumble around this point

## Poses without their own drawing yet, and the drawing that stands in on purpose.
## shortcut: heavy_hit.png is the Hotfix special's drawing; replace both when a real laptop contact is drawn.
const BORROWED: Dictionary[StringName, StringName] = {
	&"light_wind": &"walk_b", &"low_wind": &"crouch", &"rising_wind": &"crouch", &"air_wind": &"jump",
	&"throw_wind": &"walk_a", &"special_wind": &"crouch", &"ultimate_wind": &"ult_float", &"ultimate_hit": &"ult_enter", &"block_low": &"crouch", &"fall": &"hurt",
}
const DRAWN: Array[StringName] = [&"idle", &"walk_a", &"walk_b", &"crouch", &"jump", &"dash", &"block", &"hurt",
	&"light_hit", &"heavy_wind", &"heavy_hit", &"low_hit", &"rising_hit", &"air_hit", &"throw_hit", &"special_hit",
	&"intro", &"win", &"down",
	&"ult_open", &"ult_float", &"ult_type", &"ult_windup", &"ult_enter", &"ult_stuck", &"ult_punch", &"ult_done"]
const FLOATING := 0.37  ## metres that Devin hovers while typing

## Drawings made at a larger scale than the guard, and what brings them back in line. Measured on the head.
const RESIZE: Dictionary[StringName, float] = {
	&"light_hit": 0.89, &"low_hit": 0.89, &"heavy_wind": 0.95, &"heavy_hit": 0.91, &"rising_hit": 0.95, &"air_hit": 0.9,
	&"throw_hit": 0.86, &"special_hit": 0.77, &"intro": 0.92, &"win": 0.76, &"down": 0.78,
}

## Where each drawing touches the floor: middle and half width in metres, before RESIZE. Measured between the outer
## edges of the feet; airborne drawings use the body instead.
const FOOTPRINT: Dictionary[StringName, Vector2] = {
	&"idle": Vector2(0.03, 0.77), &"walk_a": Vector2(-0.03, 0.81), &"walk_b": Vector2(0.01, 0.58), &"crouch": Vector2(-0.01, 0.77),
	&"jump": Vector2(0, 0.45), &"dash": Vector2(-0.3, 0.7), &"block": Vector2(-0.01, 0.76), &"hurt": Vector2(0, 0.69),
	&"light_hit": Vector2(-0.01, 0.92), &"heavy_wind": Vector2(0, 0.85), &"heavy_hit": Vector2(0.04, 1.08),
	&"low_hit": Vector2(0.4, 0.99), &"rising_hit": Vector2(-0.1, 0.45), &"air_hit": Vector2(0, 0.5),
	&"throw_hit": Vector2(-0.14, 1.07), &"special_hit": Vector2(0.07, 0.95), &"intro": Vector2(-0.01, 0.63),
	&"win": Vector2(0.05, 0.63), &"down": Vector2(0.14, 1.29),
	&"ult_open": Vector2(0, 0.42), &"ult_float": Vector2(0.1, 0.45), &"ult_type": Vector2(0.1, 0.45),
	&"ult_windup": Vector2(0.1, 0.45), &"ult_enter": Vector2(0.1, 0.45), &"ult_stuck": Vector2(0.1, 0.45),
	&"ult_punch": Vector2(0.1, 0.45), &"ult_done": Vector2(0, 0.42),
}

## Shared by fighters, their projectiles and their portraits, so one version always matches itself.
const RECOLOUR := """
uniform bool alternate = false;
vec3 recolour(vec3 c) {
	if (!alternate) {
		return c;
	}
	float cool = clamp((c.g - c.r) * 6.0, 0.0, 1.0);
	float blue = clamp((c.b - c.g) * 6.0, 0.0, 1.0);
	vec3 gold = c.gbr * vec3(1.1, 0.75, 0.55);
	vec3 red = c.brg * vec3(1.15, 0.7, mix(0.75, 0.15, smoothstep(0.5, 0.9, c.b)));
	return mix(mix(c, gold, cool * (1.0 - blue)), red, blue);
}
"""
const SHADER := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled;
""" + RECOLOUR + """
uniform sampler2D art : source_color, filter_linear_mipmap;
uniform float flash = 0.0;
uniform float opacity = 1.0;
uniform float glitch = 0.0;  // rows slip sideways and bands of the attacker's energy run up the body
uniform vec3 surge : source_color = vec3(0.1, 0.95, 0.82);
float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9, 78.2))) * 43758.5); }
uniform vec4 tint : source_color = vec4(0.0);
void fragment() {
	vec2 uv = UV;
	uv.x += (hash(vec2(floor(UV.y * 48.0), floor(TIME * 12.0))) - 0.5) * 0.09 * glitch;
	vec4 c = texture(art, uv);
	c.rgb = recolour(c.rgb);
	c.rgb = mix(c.rgb, surge, smoothstep(0.55, 1.0, sin(UV.y * 45.0 + TIME * 7.0)) * glitch);
	ALBEDO = mix(mix(c.rgb, tint.rgb, tint.a), vec3(1.0), flash);
	ALPHA = c.a * opacity;
}
"""

## Where a pose wants the drawing to be. animate() eases towards it.
class Motion:
	var picture: StringName
	var lean := 0.0  ## degrees around the feet, forwards is positive
	var shift := 0.0
	var tumble := 0.0  ## degrees, backwards is positive
	var lift := 0.0
	var pivot := WAIST
	var speed := 18.0

static var _shared: Shader  ## one for every drawing: browsers take long to prepare each shader

static var _front := 0  ## id of the figure drawn over the other one: the last to attack

var _textures: Dictionary[StringName, Texture2D] = {}
var _picture := &""
var _time := 0.0
var _squash := 0.0  ## positive is flattened, negative is stretched tall
var _lean := 0.0
var _shift := 0.0
var _tumble := 0.0
var _hover := 0.0
var _bounce := 1.0  ## 0 to 1 through the hop after hitting the floor
var _lies_as_drawn := false  ## the fallen drawing already has its head on the side fighters fall towards
var _softness := 1.0  ## how much of the squash on landing shows
var _was_high := false
var _was_down := false
var _was_attacking := false
var _shader: ShaderMaterial
var _ghost := MeshInstance3D.new()
var _ghost_shader: ShaderMaterial
var _ghost_life := 0.0


## Material for any drawing that belongs to a fighter.
static func paint(art: Texture2D, alternate: bool) -> ShaderMaterial:
	var material := ShaderMaterial.new()
	if _shared == null:
		_shared = Shader.new()
		_shared.code = SHADER
	material.shader = _shared
	material.set_shader_parameter(&"art", art)
	material.set_shader_parameter(&"alternate", alternate)
	return material


func _init(character: StringName, alternate: bool) -> void:
	for pose in _feet():
		_textures[pose] = load(DIR % character + pose + ".png")
	var quad := QuadMesh.new()
	quad.size = CANVAS / PX_PER_METRE
	quad.center_offset.y = (FEET_Y - CANVAS.y / 2) / PX_PER_METRE
	mesh = quad
	_ghost.mesh = quad
	_ghost.top_level = true
	_ghost.visible = false
	add_child(_ghost)
	_shader = paint(_textures[&"idle"], alternate)
	_ghost_shader = paint(_textures[&"idle"], alternate)
	material_override = _shader
	_ghost.material_override = _ghost_shader
	_ghost_shader.set_shader_parameter(&"tint", Color(1, 0.35, 0.3, 0.7) if alternate else Color(0.1, 0.9, 0.85, 0.7))
	position.z = 0.3
	_front = get_instance_id()


## Breaks the picture up, for an opponent caught in a corrupted world. 0 is off.
func corrupt(amount: float, energy: Color) -> void:
	_shader.set_shader_parameter(&"surge", energy)
	_shader.set_shader_parameter(&"glitch", amount)


## Every drawing this fighter has, with its FOOTPRINT.
func _feet() -> Dictionary[StringName, Vector2]:
	return FOOTPRINT


func _sizes() -> Dictionary[StringName, float]:
	return RESIZE


func draws(pose: StringName) -> bool:
	return _textures.has(pose)


func _motion(f: FighterState, pose: StringName, delta: float) -> Motion:
	var m := Motion.new()
	m.picture = BORROWED.get(pose, pose)
	match pose:
		&"idle":
			m.lift = 0.0
			m.lean = sin(_time * 3.2) * 0.4
		&"walk_a", &"walk_b":
			# Passing through the guard between strides doubles the number of steps shown.
			var step := fposmod(_time * 7.5, 4.0)
			m.picture = [&"walk_a", &"idle", &"walk_b", &"idle"][int(step)]
			m.lift = absf(sin(step * PI / 2)) * 0.03
			m.lean = 1.5 * signf(f.vel.x * f.facing)
		&"dash":
			if f.vel.x * f.facing < 0:
				m.picture = &"jump"
				m.lean = -6.0
				m.lift = 0.08
		&"jump":
			m.tumble = -clampf(f.vel.x * f.facing / 75.0, -1, 1) * (190 - f.vel.y) * 0.05
		&"block", &"block_low":
			m.lean = -4.0 if f.state == S.BLOCKSTUN else 0.0
			m.shift = -0.06 if f.state == S.BLOCKSTUN else 0.0
		&"hurt":
			m.lean = -0.6 * minf(f.timer, 12)
			m.shift = -0.006 * minf(f.timer, 12)
		&"fall":
			m.tumble = remap(clampf(f.vel.y, -160, 180), 180, -160, 25, 100)
			m.speed = 14.0
	var floats := pose.begins_with("ult_") and not pose in [&"ult_open", &"ult_done"]
	_hover = lerpf(_hover, FLOATING if floats else 0.0, 1.0 - exp(-11.0 * delta))
	m.lift += _hover
	if floats:
		m.speed = 30.0
		match pose:
			&"ult_float":
				m.lift += sin(_time * 5.0) * 0.03
			&"ult_type":
				m.lift += sin(_time * 5.0) * 0.03
				m.lean = 2.0 + sin(_time * 38.0) * 0.7  # hammering the keys
			&"ult_windup":
				m.lean = -7.0
				m.shift = -0.08
			&"ult_enter":
				m.lean = 5.0
				m.shift = 0.08
			&"ult_punch":
				m.lean = 9.0
				m.shift = 0.18
				m.speed = 60.0
			# ult_stuck: perfectly still. That is the joke.
	elif pose.ends_with("_wind"):
		m.lean = -4.0
		m.shift = -0.08
		m.speed = 30.0
	elif pose.ends_with("_hit"):
		m.lean = 1.5
		m.shift = 0.12
		m.speed = 60.0
		if pose == &"rising_hit":
			var t := float(f.frame - f.attack.startup) / (f.attack.total() - f.attack.startup)
			m.lift = sin(clampf(t * 1.6, 0, 1) * PI) * 0.35
	if pose == &"down":
		m.lift = sin(_bounce * PI) * 0.2
		m.tumble = (1.0 - _bounce) * 20.0
		m.pivot = 0.25
		m.speed = 60.0
	return m


func animate(f: FighterState, pose: StringName, flash: float, delta: float, frozen: bool) -> void:
	var moving := 0.0 if frozen else delta
	_time += moving
	var down := pose == &"down"
	var high := f.pos.y > 0
	if _was_high and not high:
		_squash = (0.1 if down else 0.05) * _softness
	if down and not _was_down:
		_bounce = 0.0
	elif not down:
		_bounce = 1.0
	_was_high = high
	_was_down = down
	_bounce = minf(_bounce + moving * 3.6, 1.0)
	var m := _motion(f, pose, delta)
	var picture := m.picture
	if picture != _picture:
		_leave_ghost(pose.ends_with("_hit") or pose in [&"dash", &"ult_enter", &"ult_punch"])
		_picture = picture
		_shader.set_shader_parameter(&"art", _textures[picture])
		if pose.ends_with("_hit"):
			_squash = -0.02 if pose in [&"rising_hit", &"air_hit"] else 0.02
		if down:
			_tumble = m.tumble
	var weight := 1.0 - exp(-m.speed * delta)
	_lean = lerpf(_lean, m.lean, weight)
	_shift = lerpf(_shift, m.shift, weight)
	_tumble = lerpf(_tumble, m.tumble, weight)
	_squash = move_toward(_squash, 0.0, moving * 1.1)

	# Fighters fall backwards, so the face-down drawing is mirrored to keep the head on that side.
	var side := -f.facing if down and not _lies_as_drawn else f.facing
	var tall := 1.0 - _squash + (sin(_time * 3.2) * 0.005 if pose in [&"idle", &"crouch", &"win"] else 0.0)
	var size: float = _sizes().get(picture, 1.0)
	scale = Vector3(side * (1.0 + _squash) * size, tall * size, 1)
	# Tilted as a whole, never bent, so the drawing keeps its proportions.
	var spin := deg_to_rad(_tumble) * f.facing
	rotation.z = spin - deg_to_rad(_lean) * f.facing
	var swing := Vector2(0, m.pivot) - Vector2(0, m.pivot).rotated(spin)
	# Drawn on top without moving nearer to the camera and looking bigger. Attackers take the front and keep it:
	# two fighters at the same depth would swap places at random whenever they overlap.
	if f.attack and not _was_attacking:
		_front = get_instance_id()
	_was_attacking = f.attack != null
	sorting_offset = 1.0 if _front == get_instance_id() else 0.0
	position = Vector3(_shift * f.facing + swing.x, swing.y + m.lift, 0.3)
	_shader.set_shader_parameter(&"flash", flash * 0.6)
	_ghost_life = maxf(_ghost_life - moving, 0.0)
	_ghost.visible = _ghost_life > 0.0
	_ghost_shader.set_shader_parameter(&"opacity", _ghost_life * 3.0)


## Middle and half width of the floor under the current drawing, in metres from the fighter's position.
func footprint() -> Vector2:
	var feet := _feet()[_picture]
	return Vector2(_shift * signf(scale.x) + feet.x * scale.x, feet.y * absf(scale.x))


## The outgoing drawing fades behind the new one: a speed trail for attacks, a soft change otherwise.
func _leave_ghost(strong: bool) -> void:
	if _picture == &"" or not is_inside_tree():
		return
	_ghost.global_transform = global_transform.translated(Vector3(0, 0, -0.05))
	_ghost_shader.set_shader_parameter(&"art", _textures[_picture])
	_ghost_life = 0.2 if strong else 0.07
