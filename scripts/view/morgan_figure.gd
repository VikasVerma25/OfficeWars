class_name MorganFigure extends SpriteFigure
## Morgan never hurries, never bounces and never bends their back. The drawings do the acting; the body stays upright.
## Leaves a gold after-image and calendar pages behind.

const HEIGHT := 1.80 * PROFILE_METRE  ## pixels from sole to hair, standing up

## Printed by art_source/tools/morgan.py and morgan_ultimate.py, which also make every drawing the same size, so there is no RESIZE.
const FEET: Dictionary[StringName, Vector2] = {
	&"idle": Vector2(0.05, 0.59),
	&"walk_a": Vector2(-0.03, 0.73),
	&"walk_pass": Vector2(-0.02, 0.35),
	&"walk_b": Vector2(-0.02, 0.74),
	&"walk_pass_b": Vector2(0.07, 0.21),
	&"glance": Vector2(0.06, 0.60),
	&"crouch": Vector2(0.07, 0.71),
	&"jump": Vector2(0.05, 0.45),
	&"dash": Vector2(-0.10, 0.51),
	&"back_dash": Vector2(0.05, 0.52),
	&"block": Vector2(0.02, 0.35),
	&"block_low": Vector2(0.00, 0.59),
	&"hurt": Vector2(-0.02, 0.31),
	&"hurt_body": Vector2(0.02, 0.39),
	&"fall": Vector2(-0.00, 1.03),
	&"down": Vector2(-0.01, 1.08),
	&"get_up": Vector2(0.00, 0.59),
	&"tired": Vector2(-0.01, 0.41),
	&"light_wind": Vector2(0.00, 0.48),
	&"light_hit": Vector2(0.02, 0.50),
	&"light_end": Vector2(-0.01, 0.50),
	&"heavy_wind": Vector2(-0.08, 0.64),
	&"heavy_hit": Vector2(0.42, 0.20),
	&"heavy_end": Vector2(-0.00, 0.19),
	&"low_wind": Vector2(-0.01, 0.21),
	&"low_hit": Vector2(0.37, 0.63),
	&"low_end": Vector2(0.07, 0.50),
	&"rising_wind": Vector2(-0.14, 0.71),
	&"rising_hit": Vector2(-0.20, 0.25),
	&"rising_end": Vector2(0.00, 0.43),
	&"air_wind": Vector2(-0.06, 0.56),
	&"air_hit": Vector2(0.29, 1.04),
	&"air_end": Vector2(0.08, 0.61),
	&"throw_wind": Vector2(-0.01, 0.46),
	&"throw_hit": Vector2(-0.01, 0.77),
	&"throw_end": Vector2(-0.02, 0.40),
	&"special_wind": Vector2(-0.01, 0.36),
	&"special_hit": Vector2(-0.09, 0.64),
	&"special_forward_wind": Vector2(0.01, 0.62),
	&"special_forward_hit": Vector2(-0.18, 0.75),
	&"special_down_wind": Vector2(-0.00, 0.40),
	&"special_down_hit": Vector2(-0.00, 0.47),
	&"intro": Vector2(0.01, 0.21),
	&"taunt": Vector2(-0.08, 0.67),
	&"win": Vector2(-0.05, 0.65),
	&"lose": Vector2(0.11, 0.97),
	&"ult_glasses": Vector2(0.02, 0.45),
	&"ult_lift": Vector2(0.00, 0.41),
	&"ult_raise": Vector2(0.04, 0.45),
	&"ult_present": Vector2(0.02, 0.45),
	&"ult_questions": Vector2(-0.00, 0.43),
	&"ult_watch": Vector2(0.01, 0.44),
	&"ult_sky": Vector2(-0.06, 0.49),
	&"ult_point": Vector2(-0.03, 1.11),
}
const STRIDE := 700.0  ## millimetres between two walking drawings: the feet stay planted because distance turns the page
const PAGE_SIZE := 0.26
const GLANCE_EVERY := 4.5  ## seconds of standing still before checking the watch
const GLANCE := 0.9

class Page:
	var node := MeshInstance3D.new()
	var paint: ShaderMaterial
	var vel := Vector2.ZERO
	var age := 9.0
	var life := 0.45
	var settles := false  ## a sheet of paper that sways down to the floor

var _pages: Array[Page] = []
var _next_page := 0
var _waited := 0.0
var _introduced := 0.0
var _pose := &""
var _glowed := false  ## one glow for each move, however many stamps it has
var _calendar: Texture2D = load(DIR % "project_manager" + "invite.png")
var _paper: Texture2D = load(DIR % "project_manager" + "paper.png")


func _init(character: StringName, alternate: bool) -> void:
	super(character, alternate)
	_lies_as_drawn = true
	_softness = 0.3
	_ghost_shader.set_shader_parameter(&"tint", Color(1, 0.88, 0.35, 0.92))  # bright, to show in front of a sunset
	var quad := QuadMesh.new()
	quad.size = Vector2.ONE * PAGE_SIZE
	for i in 14:
		var page := Page.new()
		page.paint = paint(_calendar, false)
		page.node.mesh = quad
		page.node.material_override = page.paint
		page.node.top_level = true
		page.node.visible = false
		add_child(page.node)
		_pages.append(page)


func _feet() -> Dictionary[StringName, Vector2]:
	return FEET


func _sizes() -> Dictionary[StringName, float]:
	return {}


func _motion(f: FighterState, pose: StringName, delta: float) -> Motion:
	var m := Motion.new()
	m.picture = pose
	_waited = _waited + delta if pose == &"idle" else 0.0
	_introduced = _introduced + delta if pose == &"intro" else 0.0
	match pose:
		&"idle":
			if fmod(_waited, GLANCE_EVERY) > GLANCE_EVERY - GLANCE:
				m.picture = &"tired" if f.health * 4 <= f.data.health else &"glance"
		&"intro":
			if _introduced > 0.75:
				m.picture = &"taunt"
		&"walk_a", &"walk_b":
			var step := fposmod(f.pos.x * f.facing / STRIDE, 4.0)
			m.picture = [&"walk_a", &"walk_pass", &"walk_b", &"walk_pass_b"][int(step)]
		&"dash":
			if f.vel.x * f.facing < 0:
				m.picture = &"back_dash"
		&"block", &"block_low":
			m.shift = -0.05 if f.state == S.BLOCKSTUN else 0.0
		&"hurt":
			# Struck back a little, then straight up again as if nothing had been said.
			if f.combo % 2 == 0:
				m.picture = &"hurt_body"
			m.lean = -5.0 if f.timer > 6 else 0.0
			m.shift = -0.05 if f.timer > 6 else 0.0
			m.speed = 40.0
		&"fall":
			m.tumble = remap(clampf(f.vel.y, -160, 180), 180, -160, 0, 12)
			if f.vel.y < 0:
				m.lift = -0.3 * (1.0 - clampf(f.pos.y / 600.0, 0, 1))
		&"down":
			if f.health == 0:
				m.picture = &"lose"
			m.speed = 60.0
		&"throw_hit":
			# The friendly arm stays out until the other person has really been thrown.
			if not f.contact or f.frame < f.attack.startup + CombatSim.THROW_BREAK:
				m.picture = &"throw_wind"
			else:
				m.shift = 0.1
		&"special_forward_hit":
			# Up between two stamps, down on each of them.
			if posmod(f.frame - f.attack.startup, f.attack.rehit) >= f.attack.rehit - 4:
				m.picture = &"special_forward_wind"
			m.shift = 0.1
			m.speed = 60.0
		&"ult_point":
			m.shift = 0.12
			m.speed = 60.0
		_:
			if pose.ends_with("_wind"):
				m.lean = -2.0
				m.shift = -0.05
				m.speed = 30.0
			elif pose.ends_with("_hit"):
				m.shift = 0.1
				m.speed = 60.0
				if pose == &"rising_hit":
					var t := float(f.frame - f.attack.startup) / (f.attack.total() - f.attack.startup)
					m.lift = sin(clampf(t * 1.8, 0, 1) * PI) * 0.2
	return m


func animate(f: FighterState, pose: StringName, flash: float, delta: float, frozen: bool) -> void:
	var was_down := _was_down
	if pose != _pose:
		_pose = pose
		_glowed = false
	super(f, pose, flash, delta, frozen)
	if pose == &"down" and not was_down:
		for i in 6:
			_throw_page(_paper, Vector2(randf_range(-0.9, 0.9), 0.3), Vector2(randf_range(-0.8, 0.8), randf_range(1.8, 3.0)), 2.2)
	var moving := 0.0 if frozen else delta
	for page in _pages:
		page.age += moving
		page.node.visible = page.age < page.life
		if not page.node.visible:
			continue
		if page.settles:
			page.vel.y = maxf(page.vel.y - 7.0 * moving, -0.7)
		var sway := sin(page.age * 6.0) * 0.5 if page.settles else 0.0
		page.node.position += Vector3(page.vel.x + sway, page.vel.y, 0) * moving
		if page.node.position.y < 0.06:
			page.node.position.y = 0.06
			page.vel = Vector2.ZERO
		elif page.settles:
			page.node.rotation.z = sway * 0.8
		page.paint.set_shader_parameter(&"opacity", clampf((page.life - page.age) * 4.0, 0, 1))


## Fast moves leave a gold glow a step behind, which lingers, and tear pages off the calendar.
func _leave_ghost(strong: bool) -> void:
	if not strong:
		super(false)
	if not strong or not is_inside_tree() or _picture == &"special_forward_hit":  # lifting the clipboard for the next stamp
		return
	if not _glowed:
		_glowed = true
		super(true)
		_ghost.global_position.x -= 0.2 * signf(scale.x)  # upright poses would hide it
		_ghost_life = 0.3
	for i in 4:
		_throw_page(_calendar, Vector2(-0.15 - i * 0.16, 0.75 + i * 0.27), Vector2(-0.9 - i * 0.3, 0.5), 0.45)


## `from` is relative to the fighter, and `vel` in metres per second; both point the way the fighter faces.
func _throw_page(art: Texture2D, from: Vector2, vel: Vector2, life: float) -> void:
	var page := _pages[_next_page]
	_next_page = (_next_page + 1) % _pages.size()
	var side := signf(scale.x)
	var feet: Vector3 = get_parent().global_position
	page.node.position = feet + Vector3(from.x * side, from.y, 0.32 if art == _paper else 0.24)
	page.node.rotation.z = randf_range(-0.5, 0.5)
	page.paint.set_shader_parameter(&"art", art)
	page.vel = Vector2(vel.x * side, vel.y)
	page.settles = art == _paper
	page.life = life
	page.age = 0.0
