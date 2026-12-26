class_name PlayerInput extends RefCounted
## Turns keyboard and gamepad events into input bits for the simulation.
## Presses are latched until read, so a tap between two frames is never lost.

const F = preload("res://scripts/combat/fighter_state.gd")

const KEYS := {
	KEY_A: F.LEFT, KEY_D: F.RIGHT, KEY_W: F.UP, KEY_S: F.DOWN,
	KEY_LEFT: F.LEFT, KEY_RIGHT: F.RIGHT, KEY_UP: F.UP, KEY_DOWN: F.DOWN,
	KEY_J: F.LIGHT, KEY_K: F.HEAVY, KEY_L: F.SPECIAL,
	KEY_Z: F.LIGHT, KEY_X: F.HEAVY, KEY_C: F.SPECIAL,
	KEY_U: F.ULTIMATE, KEY_V: F.ULTIMATE,
	KEY_SHIFT: F.DASH,
}
const PAD := {JOY_BUTTON_DPAD_LEFT: F.LEFT, JOY_BUTTON_DPAD_RIGHT: F.RIGHT, JOY_BUTTON_DPAD_UP: F.UP,
	JOY_BUTTON_DPAD_DOWN: F.DOWN, JOY_BUTTON_X: F.LIGHT, JOY_BUTTON_Y: F.HEAVY, JOY_BUTTON_B: F.SPECIAL,
	JOY_BUTTON_A: F.UP, JOY_BUTTON_RIGHT_SHOULDER: F.DASH, JOY_BUTTON_LEFT_SHOULDER: F.LIGHT | F.HEAVY}
const STICK := 0.5
const DOUBLE_TAP := 12

var _held := 0
var _latched := 0
var _stick := 0
var _last_tap := {F.LEFT: -99, F.RIGHT: -99}


func read() -> int:
	var bits := _held | _stick | _latched
	_latched = 0
	return bits


## Called on pause and focus loss, because key releases are not reported after that.
func release_all() -> void:
	_held = 0
	_latched = 0
	_stick = 0


func handle(event: InputEvent) -> void:
	if event is InputEventKey and not event.echo and KEYS.has(event.physical_keycode):
		_press(KEYS[event.physical_keycode], event.pressed)
	elif event is InputEventJoypadButton and PAD.has(event.button_index):
		_press(PAD[event.button_index], event.pressed)
	elif event is InputEventJoypadMotion and event.axis == JOY_AXIS_TRIGGER_RIGHT:
		var down: bool = event.axis_value > STICK
		if down != (_held & F.ULTIMATE != 0):
			_press(F.ULTIMATE, down)
	elif event is InputEventJoypadMotion:
		var before := _stick
		if event.axis == JOY_AXIS_LEFT_X:
			_stick = _stick & ~(F.LEFT | F.RIGHT) | _axis(event.axis_value, F.LEFT, F.RIGHT)
		elif event.axis == JOY_AXIS_LEFT_Y:
			_stick = _stick & ~(F.UP | F.DOWN) | _axis(event.axis_value, F.UP, F.DOWN)
		_tap(_stick & ~before)


func _axis(value: float, low: int, high: int) -> int:
	return low if value < -STICK else (high if value > STICK else 0)


func _press(bit: int, pressed: bool) -> void:
	if pressed:
		_held |= bit
		_latched |= bit
		_tap(bit)
	else:
		_held &= ~bit


## Tapping a direction twice, or tapping it with Shift held, dashes.
func _tap(bit: int) -> void:
	if not _last_tap.has(bit):
		return
	var now := Engine.get_physics_frames()
	if now - _last_tap[bit] <= DOUBLE_TAP:
		_latched |= F.DASH
		_last_tap[bit] = -99
	else:
		_last_tap[bit] = now
