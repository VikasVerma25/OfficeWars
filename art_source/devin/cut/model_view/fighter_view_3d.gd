class_name FighterView extends Node3D
## Shows one fighter, as a rigged model when there is one and otherwise as a placeholder mannequin.
## Poses follow the simulation's frame counters, so animation can never change when a hit lands.

const S := FighterState.S
const THIGH := 0.42
const SHIN := 0.42

# lean, front shoulder, front elbow, back shoulder, back elbow, front hip, front knee, back hip, back knee (degrees)
const GUARD: Array[float] = [8, 45, 85, 25, 100, 22, -22, -18, -14]
const POSES: Dictionary[StringName, Array] = {
	&"idle": GUARD,
	&"intro": [-4, 60, 100, 5, 20, 8, -4, -8, -4],
	&"walk_a": [8, 45, 85, 25, 100, 32, -12, -28, -20],
	&"walk_b": [8, 40, 85, 30, 100, -12, -28, 18, -10],
	&"crouch": [25, 55, 95, 35, 105, 85, -125, 35, -120],
	&"jump": [12, 80, 60, -30, 60, 80, -100, 20, -90],
	&"dash": [32, 20, 70, -50, 50, 60, -40, -45, -15],
	&"block": [-4, 85, 105, 75, 115, 20, -25, -22, -18],
	&"block_low": [18, 80, 105, 70, 115, 85, -125, 35, -120],
	&"hurt": [-28, -25, 40, -40, 30, 25, -15, -5, -25],
	&"fall": [-75, 60, 20, 100, 20, 45, -40, 20, -30],
	&"down": [-90, 5, 12, 150, 40, 47, -6, 40, -4],
	&"win": [-8, 165, 10, 165, 10, 10, 0, -10, 0],
	&"light_wind": [2, 10, 125, 25, 100, 25, -30, -20, -15],
	&"light_hit": [16, 108, 0, 10, 110, 32, -25, -28, -8],
	&"heavy_wind": [-16, 30, 90, -75, 80, 10, -25, -25, -30],
	&"heavy_hit": [34, 10, 90, 128, 0, 48, -45, -42, -5],
	&"low_wind": [22, 40, 110, 30, 105, 85, -125, 35, -120],
	&"low_hit": [12, 45, 95, 20, 100, 82, -4, 38, -125],
	&"rising_wind": [38, 0, 60, -45, 60, 70, -105, 25, -105],
	&"rising_hit": [-10, 170, 5, 20, 80, 12, -10, -22, -8],
	&"air_wind": [0, 40, 90, 20, 90, 90, -110, 30, -90],
	&"air_hit": [22, 30, 70, -40, 60, 62, 0, -20, -80],
	&"throw_wind": [5, 60, 50, 60, 50, 25, -25, -20, -15],
	&"throw_hit": [26, 112, 10, 112, 10, 40, -35, -35, -8],
	&"special_wind": [-10, 150, 60, 20, 90, 15, -20, -20, -20],
	&"special_hit": [22, 112, 0, 10, 80, 38, -35, -32, -8],
}

## Poses that differ for one character's own moves.
const OWN_POSES: Dictionary[StringName, Dictionary] = {
	&"developer": {
		&"idle": [14, 62, 78, 30, 112, 42, -48, -20, -34],
		&"intro": [-6, 48, 88, 20, 30, 12, -6, -14, -6],
		&"walk_a": [14, 62, 78, 30, 112, 48, -34, -34, -26],
		&"walk_b": [14, 58, 82, 34, 110, 14, -44, 6, -40],
		&"block": [2, 92, 78, 84, 88, 34, -46, -26, -34],
		&"light_wind": [6, 20, 130, 30, 112, 38, -50, -18, -40],
		&"light_hit": [16, 118, -4, -10, 120, 44, -40, -36, -8],
		&"heavy_wind": [-22, 165, 50, 160, 55, 48, -60, -12, -46],
		&"heavy_hit": [28, 128, -4, 122, 4, 54, -50, -44, -6],
		&"rising_hit": [-8, 176, 4, -20, 90, 20, -14, -26, -10],
		&"special_wind": [-6, 130, 70, 30, 100, 34, -50, -20, -40],
		&"special_hit": [42, 82, 4, -30, 60, 70, -92, -40, -40],
	},
}

## How far the hips and chest open towards the camera, for poses that differ from the guard.
const GUARD_TWIST := Vector2(35, 40)
const TWISTS: Dictionary[StringName, Vector2] = {
	&"intro": Vector2(45, 55), &"win": Vector2(55, 65), &"block": Vector2(30, 15), &"block_low": Vector2(30, 15),
	&"light_wind": Vector2(30, 15), &"light_hit": Vector2(50, 75), &"heavy_wind": Vector2(45, 60),
	&"heavy_hit": Vector2(15, 5), &"rising_wind": Vector2(25, 10), &"rising_hit": Vector2(45, 70),
	&"special_hit": Vector2(40, 60), &"throw_hit": Vector2(20, 5), &"hurt": Vector2(25, 5),
}

var fighter: FighterState
var previous := Vector2.ZERO
var target := Vector2.ZERO
var victory := false
var introducing := false

var _pose: Array[float] = GUARD.duplicate()
var _joints: Dictionary[StringName, Node3D] = {}
var _material: StandardMaterial3D
var _flash := 0.0
var _stride := 0.0
var _countdown: Label3D
var _twist := GUARD_TWIST
var _model: ModelFigure  ## null while a character still uses the mannequin
var _prop: Node3D


func setup(f: FighterState) -> void:
	fighter = f
	_build()
	snap()


func snap() -> void:
	target = Vector2(fighter.pos) / 1000.0
	previous = target


func after_step() -> void:
	previous = target
	target = Vector2(fighter.pos) / 1000.0


func flash() -> void:
	_flash = 1.0


func draw(delta: float, alpha: float, frozen: bool) -> void:
	var p := previous.lerp(target, alpha)
	if frozen and fighter.state in [S.HITSTUN, S.LAUNCHED, S.BLOCKSTUN]:
		p.x += randf_range(-0.035, 0.035)
	# The attacker is drawn in front, so the blow is never hidden behind its target.
	position = Vector3(p.x, p.y, 0.45 if fighter.attack else 0.0)
	var yaw := deg_to_rad(-22.0 if fighter.facing > 0 else 202.0)
	rotation.y = lerp_angle(rotation.y, yaw, minf(delta * 18.0, 1.0))
	if not frozen:
		_stride += delta
	if _model:
		rotation.y = deg_to_rad(-15.0 * fighter.facing)
	_blend_pose(_pose_name(), delta)  # settles during hit-stop, so the freeze holds full extension
	_material.emission_energy_multiplier = _flash * 2.5
	if _prop:
		_prop.visible = fighter.attack != null and fighter.attack.id == &"heavy"
	_flash = maxf(_flash - delta * 9.0, 0.0)
	_countdown.visible = fighter.status != null
	if fighter.status:
		var left := fighter.status_left / 60.0
		_countdown.text = "DUE IN %.1f" % left
		_countdown.scale = Vector3.ONE * (1.0 + (0.18 * absf(sin(left * TAU)) if left < 2.0 else 0.0))
		_countdown.modulate = Color(1, 0.85, 0.3).lerp(Color(1, 0.15, 0.1), clampf(1.0 - left / 4.0, 0, 1))


func _pose_name() -> StringName:
	if fighter.attack:
		var a := fighter.attack
		if fighter.frame < a.startup - 2:
			return a.id + &"_wind"
		if fighter.frame < a.startup + a.active + 4:
			return a.id + &"_hit"
		return &"crouch" if a.id == &"low" else (&"jump" if a.id == &"air" else &"idle")
	match fighter.state:
		S.WALK:
			return &"walk_a" if sin(_stride * 13.0) > 0 else &"walk_b"
		S.CROUCH, S.PREJUMP:
			return &"crouch"
		S.AIRBORNE:
			return &"jump"
		S.DASH:
			return &"dash"
		S.BLOCK, S.BLOCKSTUN:
			return &"block_low" if fighter.held & FighterState.DOWN else &"block"
		S.HITSTUN, S.THROWN:
			return &"hurt"
		S.LAUNCHED:
			return &"fall"
		S.KNOCKDOWN, S.KO:
			return &"down"
	if victory:
		return &"win"
	return &"intro" if introducing else &"idle"


func _blend_pose(pose: StringName, delta: float) -> void:
	if not POSES.has(pose):
		push_error("No pose '%s'" % pose)
		return
	var speed := 16.0
	if pose.ends_with("_hit"):
		speed = 60.0
	elif pose.ends_with("_wind") or pose in [&"block", &"block_low", &"hurt"]:
		speed = 32.0
	elif fighter.attack:
		speed = 9.0
	var goal: Array = POSES[pose]
	if _model:
		goal = OWN_POSES.get(fighter.data.id, {}).get(pose, goal)
	var weight := 1.0 - exp(-speed * delta)
	for i in _pose.size():
		_pose[i] = lerpf(_pose[i], goal[i], weight)
	_twist = _twist.lerp(TWISTS.get(pose, GUARD_TWIST), weight)
	if _model:
		_model.apply(_pose, _twist, sin(_stride * 3.5) * 1.5, fighter.facing)
	else:
		_apply_pose()


func _apply_pose() -> void:
	var breathe := sin(_stride * 3.5) * 1.5
	# Past 45 degrees the whole body tips over instead of folding at the waist.
	var tip := maxf(absf(_pose[0]) - 45.0, 0.0) * -signf(_pose[0])
	_joints.pelvis.rotation_degrees.z = tip
	_joints.torso.rotation_degrees.z = clampf(-_pose[0], -45, 45) + breathe
	_joints.arm_f.rotation_degrees.z = _pose[1]
	_joints.fore_f.rotation_degrees.z = _pose[2]
	_joints.arm_b.rotation_degrees.z = _pose[3]
	_joints.fore_b.rotation_degrees.z = _pose[4]
	_joints.leg_f.rotation_degrees.z = _pose[5]
	_joints.shin_f.rotation_degrees.z = _pose[6]
	_joints.leg_b.rotation_degrees.z = _pose[7]
	_joints.shin_b.rotation_degrees.z = _pose[8]
	var reach := 0.0
	for leg: int in [5, 7]:
		var hip := deg_to_rad(_pose[leg] + tip)
		reach = maxf(reach, THIGH * cos(hip) + SHIN * cos(hip + deg_to_rad(_pose[leg + 1])))
	_joints.pelvis.position.y = maxf(reach, 0.16) + 0.05


func _build() -> void:
	if ModelFigure.exists_for(fighter.data.id):
		_model = ModelFigure.new(fighter.data.id, _dress)
		add_child(_model)
		if fighter.data.id == &"developer":
			_prop = load("res://assets/characters/developer/laptop.glb").instantiate()
			_prop.position = Vector3(0.02, -0.12, 0.06)
			_model.hold(_prop)
	else:
		_build_mannequin()
	_countdown = _label("", 72, 0.0045)
	_countdown.position.y = 2.25
	_countdown.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_countdown.no_depth_test = true
	_countdown.visible = false


func _build_mannequin() -> void:
	_dress(StandardMaterial3D.new())
	_material.vertex_color_use_as_albedo = true
	_build_morgan()


## Toon shading, hit flash and an ink outline, to sit with the illustrated arena.
func _dress(from: StandardMaterial3D) -> StandardMaterial3D:
	_material = from.duplicate()
	_material.diffuse_mode = BaseMaterial3D.DIFFUSE_TOON
	_material.roughness = 0.8
	_material.emission_enabled = true
	_material.emission = Color.WHITE
	_material.emission_energy_multiplier = 0.0
	_material.albedo_color = Color(0.82, 0.82, 0.82) if from.albedo_texture else Color.WHITE
	var ink := StandardMaterial3D.new()
	ink.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ink.albedo_color = Color(0.05, 0.03, 0.08)
	ink.cull_mode = BaseMaterial3D.CULL_FRONT
	ink.grow = true
	ink.grow_amount = 0.014
	_material.next_pass = ink
	return _material


func _body(top: Color, forearm: Color, trousers: Color, shoes: Color, skin: Color) -> void:
	var pelvis := _joint(&"pelvis", self, Vector3(0, 0.9, 0))
	_ball(pelvis, Vector3(0.3, 0.28, 0.38), Vector3(0, 0.02, 0), trousers)
	var torso := _joint(&"torso", pelvis, Vector3(0, 0.1, 0))
	_limb(torso, 0.17, 0.52, Vector3(0, 0.2, 0), top, Vector3(0.95, 1, 1.15))
	_ball(torso, Vector3(0.34, 0.34, 0.56), Vector3(0, 0.42, 0), top)
	_limb(torso, 0.07, 0.24, Vector3(0.01, 0.6, 0), skin)
	_ball(torso, Vector3(0.29, 0.34, 0.27), Vector3(0.03, 0.77, 0), skin)
	_ball(torso, Vector3(0.07, 0.06, 0.05), Vector3(0.185, 0.75, 0), skin)
	for z: float in [-0.06, 0.06]:
		_ball(torso, Vector3(0.03, 0.055, 0.055), Vector3(0.158, 0.8, z), Color.WHITE)
		_ball(torso, Vector3(0.02, 0.035, 0.03), Vector3(0.174, 0.8, z), Color(0.05, 0.04, 0.05))
	for side: Array in [[&"arm_f", &"fore_f", &"leg_f", &"shin_f", 1.0], [&"arm_b", &"fore_b", &"leg_b", &"shin_b", -1.0]]:
		var z: float = side[4]
		var arm := _joint(side[0], torso, Vector3(0, 0.47, z * 0.28))
		_limb(arm, 0.085, 0.38, Vector3(0, -0.13, 0), top)
		var fore := _joint(side[1], arm, Vector3(0, -0.29, 0))
		_limb(fore, 0.066, 0.34, Vector3(0, -0.13, 0), forearm)
		_ball(fore, Vector3(0.19, 0.2, 0.17), Vector3(0, -0.34, 0), skin)
		var leg := _joint(side[2], pelvis, Vector3(0, 0, z * 0.12))
		_limb(leg, 0.11, THIGH + 0.18, Vector3(0, -THIGH / 2, 0), trousers)
		var shin := _joint(side[3], leg, Vector3(0, -THIGH, 0))
		_limb(shin, 0.09, SHIN + 0.12, Vector3(0, -SHIN / 2 + 0.02, 0), trousers)
		_ball(shin, Vector3(0.32, 0.14, 0.16), Vector3(0.07, -SHIN + 0.01, 0), shoes)


func _build_morgan() -> void:
	var skin := Color(0.89, 0.64, 0.48)
	var hair := Color(0.3, 0.17, 0.1)
	var tie := Color(0.62, 0.1, 0.17)
	_body(Color(0.93, 0.9, 0.84), skin, Color(0.27, 0.2, 0.17), Color(0.12, 0.08, 0.06), skin)
	var torso := _joints[&"torso"]
	_box(torso, Vector3(0.03, 0.4, 0.085), Vector3(0.185, 0.27, 0), tie)
	_box(torso, Vector3(0.05, 0.06, 0.07), Vector3(0.17, 0.49, 0), tie)
	_limb(_joints[&"pelvis"], 0.165, 0.34, Vector3(0, 0.06, 0), Color(0.16, 0.09, 0.05), Vector3(1, 0.4, 1.17))
	_ball(torso, Vector3(0.31, 0.2, 0.3), Vector3(-0.02, 0.89, 0), hair)
	_ball(torso, Vector3(0.2, 0.13, 0.24), Vector3(0.1, 0.94, 0.02), hair)
	_ball(torso, Vector3(0.12, 0.26, 0.29), Vector3(-0.09, 0.8, 0), hair)
	_ball(torso, Vector3(0.17, 0.12, 0.2), Vector3(0.1, 0.65, 0), hair)
	_box(torso, Vector3(0.03, 0.02, 0.13), Vector3(0.18, 0.715, 0), hair)
	for z: float in [-0.062, 0.062]:
		_box(torso, Vector3(0.012, 0.014, 0.1), Vector3(0.195, 0.838, z), Color(0.05, 0.05, 0.06))
		_box(torso, Vector3(0.012, 0.014, 0.1), Vector3(0.195, 0.768, z), Color(0.05, 0.05, 0.06))
		_box(torso, Vector3(0.18, 0.014, 0.012), Vector3(0.11, 0.82, z * 2.15), Color(0.05, 0.05, 0.06))
	_limb(_joints[&"fore_f"], 0.078, 0.17, Vector3(0, -0.23, 0), Color(0.1, 0.1, 0.12))
	_box(_joints[&"fore_f"], Vector3(0.05, 0.08, 0.08), Vector3(0.07, -0.23, 0), Color(1.0, 0.78, 0.2))


func _joint(id: StringName, parent: Node3D, at: Vector3) -> Node3D:
	var node := Node3D.new()
	node.position = at
	parent.add_child(node)
	_joints[id] = node
	return node


func _box(parent: Node3D, size: Vector3, at: Vector3, color: Color) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	_add(parent, mesh, at, color)


func _ball(parent: Node3D, size: Vector3, at: Vector3, color: Color) -> void:
	var mesh := SphereMesh.new()
	mesh.radius = 0.5
	mesh.height = 1.0
	mesh.radial_segments = 20
	mesh.rings = 10
	_add(parent, mesh, at, color, size)


func _limb(parent: Node3D, radius: float, length: float, at: Vector3, color: Color, stretch := Vector3.ONE) -> void:
	var mesh := CapsuleMesh.new()
	mesh.radius = radius
	mesh.height = length
	mesh.radial_segments = 14
	mesh.rings = 4
	_add(parent, mesh, at, color, stretch)


## Bakes size and colour into the vertices, so a whole fighter shares one flashing material
## and outlines keep an even width.
func _add(parent: Node3D, mesh: PrimitiveMesh, at: Vector3, color: Color, stretch := Vector3.ONE) -> void:
	var arrays := mesh.get_mesh_arrays()
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	for i in vertices.size():
		vertices[i] *= stretch
		normals[i] = (normals[i] / stretch).normalized()
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_TANGENT] = null
	var colors := PackedColorArray()
	colors.resize(vertices.size())
	colors.fill(color)
	arrays[Mesh.ARRAY_COLOR] = colors
	var baked := ArrayMesh.new()
	baked.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var node := MeshInstance3D.new()
	node.mesh = baked
	node.material_override = _material
	node.position = at
	parent.add_child(node)


func _label(text: String, size: int, pixel: float) -> Label3D:
	var label := Label3D.new()
	label.text = text
	label.font_size = size
	label.pixel_size = pixel
	label.outline_size = 14
	add_child(label)
	return label
