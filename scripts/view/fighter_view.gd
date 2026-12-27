class_name FighterView extends Node3D
## Shows one fighter: picks the pose, and leaves how it moves to the fighter's own figure.
## Poses follow the simulation's frame counters, so animation can never change when a hit lands.

const S := FighterState.S

## Every pose the fight can ask for. A figure needs a drawing, or a stand-in, for each of them.
const POSES: Array[StringName] = [&"idle", &"intro", &"walk_a", &"walk_b", &"crouch", &"jump", &"dash", &"block", &"block_low",
	&"hurt", &"fall", &"down", &"win", &"light_wind", &"light_hit", &"heavy_wind", &"heavy_hit", &"low_wind", &"low_hit",
	&"rising_wind", &"rising_hit", &"air_wind", &"air_hit", &"throw_wind", &"throw_hit", &"special_wind", &"special_hit",
	&"ultimate_wind", &"ultimate_hit"]

var fighter: FighterState
var previous := Vector2.ZERO
var target := Vector2.ZERO
var victory := false
var introducing := false

var _flash := 0.0
var _countdown: Label3D
var act := &""  ## drawing chosen by an ultimate, in place of the usual one
var _sprite: SpriteFigure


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


func corrupt(amount: float, energy: Color) -> void:
	_sprite.corrupt(amount, energy)


func flash() -> void:
	_flash = 1.0


func draw(delta: float, alpha: float, frozen: bool) -> void:
	var p := previous.lerp(target, alpha)
	if frozen and fighter.state in [S.HITSTUN, S.LAUNCHED, S.BLOCKSTUN]:
		p.x += randf_range(-0.035, 0.035)
	position = Vector3(p.x, p.y, 0)
	_sprite.animate(fighter, _pose_name(), _flash, delta, frozen)
	_flash = maxf(_flash - delta * 9.0, 0.0)
	_countdown.visible = fighter.status != null
	if fighter.status:
		var left := fighter.status_left / 60.0
		_countdown.text = "DUE IN %.1f" % left
		_countdown.scale = Vector3.ONE * (1.0 + (0.18 * absf(sin(left * TAU)) if left < 2.0 else 0.0))
		_countdown.modulate = Color(1, 0.85, 0.3).lerp(Color(1, 0.15, 0.1), clampf(1.0 - left / 4.0, 0, 1))


func footprint() -> Vector2:
	return _sprite.footprint()


## Metres between the fighter and the floor, including hops that only the drawing makes.
func height() -> float:
	return position.y + maxf(_sprite.position.y, 0.0)


func _pose_name() -> StringName:
	if act != &"":
		return act
	if fighter.attack:
		var a := fighter.attack
		if fighter.frame < a.startup - 2:
			return a.id + &"_wind"
		if fighter.frame < a.startup + a.active + a.recovery / 2:
			return a.id + &"_hit"
		if _sprite.draws(a.id + &"_end"):
			return a.id + &"_end"
		return &"crouch" if a.id == &"low" else (&"jump" if a.id == &"air" else &"idle")
	match fighter.state:
		S.WALK:
			return &"walk_a"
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
		S.KNOCKDOWN when fighter.timer < 14 and fighter.health > 0:
			return &"get_up" if _sprite.draws(&"get_up") else &"crouch"
		S.KNOCKDOWN, S.KO:
			return &"down"
	if victory:
		return &"win"
	return &"intro" if introducing else &"idle"


func _build() -> void:
	match fighter.data.id:
		&"project_manager":
			_sprite = MorganFigure.new(fighter.data.id, fighter.data.alternate)
		_:
			_sprite = SpriteFigure.new(fighter.data.id, fighter.data.alternate)
	add_child(_sprite)
	_countdown = _label("", 72, 0.0045)
	_countdown.position.y = 2.25
	_countdown.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_countdown.no_depth_test = true
	_countdown.visible = false


func _label(text: String, size: int, pixel: float) -> Label3D:
	var label := Label3D.new()
	label.text = text
	label.font_size = size
	label.pixel_size = pixel
	label.outline_size = 14
	add_child(label)
	return label
