class_name SpriteFigure extends MeshInstance3D
## Drawn fighter: one full-body picture per pose, brought to life with squash, breathing and tilt.
## Pictures share a 900x640 canvas at 215 px per metre, feet at (450, 590), facing right.

const DIR := "res://assets/characters/%s/"
const PX_PER_METRE := 215.0
const CANVAS := Vector2(900, 640)
const FEET_Y := 590.0

## Poses without their own drawing yet, and the drawing that stands in on purpose.
const BORROWED: Dictionary[StringName, StringName] = {
	&"light_wind": &"walk_b", &"low_wind": &"crouch", &"rising_wind": &"crouch", &"air_wind": &"jump",
	&"throw_wind": &"walk_a", &"special_wind": &"crouch", &"block_low": &"crouch", &"fall": &"hurt",
}
const DRAWN: Array[StringName] = [&"idle", &"walk_a", &"walk_b", &"crouch", &"jump", &"dash", &"block", &"hurt",
	&"light_hit", &"heavy_wind", &"heavy_hit", &"low_hit", &"rising_hit", &"air_hit", &"throw_hit", &"special_hit",
	&"intro", &"win", &"down"]

const SHADER := """
shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled;
uniform sampler2D art : source_color, filter_linear_mipmap;
uniform float flash = 0.0;
void fragment() {
	vec4 c = texture(art, UV);
	ALBEDO = mix(c.rgb, vec3(1.0), flash);
	ALPHA = c.a;
}
"""

var _textures: Dictionary[StringName, Texture2D] = {}
var _pose := &""
var _pop := 0.0
var _time := 0.0
var _shader := ShaderMaterial.new()


static func exists_for(character: StringName) -> bool:
	return ResourceLoader.exists(DIR % character + "idle.png")


func _init(character: StringName) -> void:
	for pose in DRAWN:
		_textures[pose] = load(DIR % character + pose + ".png")
	var quad := QuadMesh.new()
	quad.size = CANVAS / PX_PER_METRE
	quad.center_offset.y = (FEET_Y - CANVAS.y / 2) / PX_PER_METRE
	mesh = quad
	_shader.shader = Shader.new()
	_shader.shader.code = SHADER
	material_override = _shader
	position.z = 0.3


func show_pose(pose: StringName, facing: int, flash: float, delta: float, frozen: bool) -> void:
	var picture: StringName = BORROWED.get(pose, pose)
	if not _textures.has(picture):
		push_error("No drawing for pose '%s'" % pose)
		return
	if pose != _pose:
		_pose = pose
		_pop = 1.0
		_shader.set_shader_parameter(&"art", _textures[picture])
	if not frozen:
		_time += delta
		_pop = move_toward(_pop, 0.0, delta * 7.0)
	_shader.set_shader_parameter(&"flash", flash * 0.85)
	var stretch := 1.0 + _pop * _pop * (0.09 if pose.ends_with("_hit") else 0.04)
	var breathe := 1.0 + (sin(_time * 4.0) * 0.008 if pose in [&"idle", &"crouch", &"win"] else 0.0)
	scale = Vector3(facing * stretch, breathe / stretch, 1)
	rotation.z = facing * (0.9 if pose == &"fall" else 0.0)
	position.y = 0.35 if pose == &"fall" else (absf(sin(_time * 11.0)) * 0.025 if pose.begins_with("walk") else 0.0)
