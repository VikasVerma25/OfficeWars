class_name ModelFigure extends Node3D
## Rigged 3D fighter. Turns FighterView's joint angles into bone rotations.
## Bones rest unrotated, with +Z forward and the character's left on +X.

const PATH := "res://assets/characters/%s/model.glb"
const SCALE := 1.12
const ANKLE := 0.147  ## ankle joint height above the sole

var _skeleton: Skeleton3D
var _global: Dictionary[StringName, Basis] = {}


static func exists_for(character: StringName) -> bool:
	return ResourceLoader.exists(PATH % character)


## `dress` receives the model's own material and returns the one to show.
func _init(character: StringName, dress: Callable) -> void:
	var model: Node3D = load(PATH % character).instantiate()
	model.rotation_degrees.y = 90
	add_child(model)
	_skeleton = model.find_child("Skeleton3D")
	var mesh: MeshInstance3D = model.find_children("*", "MeshInstance3D")[0]
	mesh.material_override = dress.call(mesh.mesh.surface_get_material(0))
	mesh.extra_cull_margin = 1.0


## Puts a prop in the left hand.
func hold(prop: Node3D) -> void:
	var hand := BoneAttachment3D.new()
	hand.bone_name = "Hand_L"
	_skeleton.add_child(hand)
	hand.add_child(prop)


## `pose` is FighterView's nine angles. `twist` is how far hips and chest open towards the camera.
func apply(pose: Array[float], twist: Vector2, breathe: float, facing: int) -> void:
	# Mirrored rather than turned, so the chest always faces the camera.
	scale = Vector3(facing, 1, 1) * SCALE
	var bend := clampf(pose[0], -45, 45) + breathe
	var tip := maxf(absf(pose[0]) - 45.0, 0.0) * signf(pose[0])
	_turn(&"Hips", &"Root", _basis(tip, twist.x))
	_turn(&"Spine", &"Hips", _basis(tip + bend * 0.5, (twist.x + twist.y) / 2))
	_turn(&"Chest", &"Spine", _basis(tip + bend, twist.y))
	_turn(&"Neck", &"Chest", _basis(tip + bend * 0.6, twist.y * 0.5))
	_turn(&"Head", &"Neck", _basis(tip + bend * 0.25, 48))
	for side: Array in [["_L", 1.0, 1], ["_R", -1.0, 3]]:
		var s: String = side[0]
		var i: int = side[2]
		var upper := pose[i] - bend - tip
		_turn(&"Clavicle" + s, &"Chest", _global[&"Chest"])
		_aim(&"UpperArm" + s, &"Clavicle" + s, &"Forearm" + s, upper, side[1] * 0.3)
		_aim(&"Forearm" + s, &"UpperArm" + s, &"Hand" + s, upper + pose[i + 1], side[1] * -0.12)
		_turn(&"Hand" + s, &"Forearm" + s, _global[&"Forearm" + s])
	var ankles: Array[float] = []
	for side: Array in [["_L", 1.0, 5, 8.0], ["_R", -1.0, 7, 48.0]]:
		var s: String = side[0]
		var i: int = side[2]
		var thigh := pose[i] - tip
		var shin := thigh + pose[i + 1]
		_global[&"Knee"] = _basis(0, side[3])
		_aim(&"Thigh" + s, &"Hips", &"Shin" + s, thigh, side[1] * 0.16, &"Knee")
		_aim(&"Shin" + s, &"Thigh" + s, &"Foot" + s, shin, side[1] * 0.06)
		ankles.append((_global[&"Hips"] * _rest(&"Thigh" + s) + _global[&"Thigh" + s] * _rest(&"Shin" + s)
			+ _global[&"Shin" + s] * _rest(&"Foot" + s)).y)
	var low := minf(ankles[0], ankles[1])
	for n in 2:
		var s: String = ["_L", "_R"][n]
		# Planted feet stay flat. Lifted ones follow the shin.
		var lifted := clampf((ankles[n] - low) / 0.2, 0, 1) if absf(tip) < 1.0 else 1.0
		var flat := _basis(0, [8.0, 48.0][n]).get_rotation_quaternion()
		_turn(&"Foot" + s, &"Shin" + s, Basis(flat.slerp(_global[&"Shin" + s].get_rotation_quaternion(), lifted)))
	_skeleton.set_bone_pose_position(_skeleton.find_bone("Hips"), Vector3(0, maxf(ANKLE - low, 0.11), 0))


## Leaning forward and opening towards the camera, in degrees.
func _basis(forward: float, open: float) -> Basis:
	return Basis(Vector3.RIGHT, deg_to_rad(forward)) * Basis(Vector3.UP, deg_to_rad(-open))


func _rest(bone: StringName) -> Vector3:
	return _skeleton.get_bone_rest(_skeleton.find_bone(bone)).origin


func _turn(bone: StringName, parent: StringName, to: Basis) -> void:
	_global[bone] = to
	var local: Basis = _global.get(parent, Basis.IDENTITY).inverse() * to
	_skeleton.set_bone_pose_rotation(_skeleton.find_bone(bone), local.get_rotation_quaternion())


## Points `bone` at `angle` degrees forward of straight down, twisting it as little as possible.
func _aim(bone: StringName, parent: StringName, child: StringName, angle: float, out: float, twist_from := &"") -> void:
	var a := deg_to_rad(angle)
	var way := Vector3(out, -cos(a), sin(a)).normalized()
	var from: Basis = _global[twist_from if twist_from else parent]
	_turn(bone, parent, from * Basis(Quaternion(_rest(child).normalized(), (from.inverse() * way).normalized())))
