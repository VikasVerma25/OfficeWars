class_name FighterState extends RefCounted
## One fighter's complete combat state. Integers only.

enum S { IDLE, WALK, CROUCH, PREJUMP, AIRBORNE, DASH, ATTACK, BLOCK, BLOCKSTUN, HITSTUN, LAUNCHED, KNOCKDOWN, THROWN, KO }

const LEFT := 1
const RIGHT := 2
const UP := 4
const DOWN := 8
const LIGHT := 16
const HEAVY := 32
const SPECIAL := 64
const DASH := 128
const ULTIMATE := 256
const BUTTONS: Array[int] = [UP, LIGHT, HEAVY, SPECIAL, DASH, ULTIMATE]

const BAR := 1000
const METER_MAX := 3 * BAR

const BUFFER := 8
const NEVER := 999

var data: CharacterData
var pos := Vector2i.ZERO
var vel := Vector2i.ZERO
var facing := 1
var state := S.IDLE
var timer := 0
var health := 0
var wins := 0
var invulnerable := 0
var meter := 0  ## kept between rounds

var attack: AttackData
var frame := 0
var contact := false
var jump_dir := 0
var chain := 0  # lights in a row

var combo := 0
var juggle := 0
var status: StatusData
var status_left := 0

var held := 0
var since: Dictionary[int, int] = {}  # frames since each button was pressed
var used: Dictionary[int, bool] = {}  # that press already started something


func read_input(bits: int, ageing: bool) -> void:
	for b in BUTTONS:
		if bits & b and not held & b:
			since[b] = 0
			used[b] = false
		elif ageing:
			since[b] = mini(since[b] + 1, NEVER)
	held = bits


func buffered(b: int) -> bool:
	return not used[b] and since[b] <= BUFFER


func gain(amount: int) -> void:
	meter = mini(meter + amount, METER_MAX)


func pressed_both(window: int) -> bool:
	return since[LIGHT] <= window and since[HEAVY] <= window


func reset(x: int, face: int) -> void:
	pos = Vector2i(x, 0)
	facing = face
	health = data.health
	invulnerable = 0
	status = null
	status_left = 0
	held = 0
	for b in BUTTONS:
		since[b] = NEVER
		used[b] = true
	to_neutral()


## Back to neutral, which also ends any combo being suffered.
func to_neutral() -> void:
	state = S.IDLE if pos.y == 0 else S.AIRBORNE
	attack = null
	timer = 0
	combo = 0
	juggle = 0
	if pos.y == 0:
		vel = Vector2i.ZERO


func hurtbox() -> Rect2i:
	var box := data.hurtbox_stand
	if pos.y > 0:
		box = data.hurtbox_air
	elif state == S.CROUCH or (state in [S.BLOCK, S.BLOCKSTUN] and held & DOWN) or (attack and attack.id == &"low"):
		box = data.hurtbox_crouch
	return place(box)


func hitbox() -> Rect2i:
	return place(attack.box)


func place(box: Rect2i) -> Rect2i:
	return Rect2i(pos + mirrored(box, facing).position, box.size)


static func mirrored(box: Rect2i, face: int) -> Rect2i:
	return box if face > 0 else Rect2i(-box.end.x, box.position.y, box.size.x, box.size.y)


func is_active() -> bool:
	return attack != null and frame >= attack.startup and frame < attack.startup + attack.active


func can_be_struck() -> bool:
	return health > 0 and invulnerable == 0 and not state in [S.KNOCKDOWN, S.THROWN, S.KO] \
			and not (state == S.LAUNCHED and juggle >= CombatSim.MAX_JUGGLE)


func can_be_thrown() -> bool:
	return health > 0 and invulnerable == 0 and pos.y == 0 \
			and state in [S.IDLE, S.WALK, S.CROUCH, S.BLOCK, S.ATTACK, S.DASH]


func holding_back() -> bool:
	return held & (LEFT | RIGHT) == back_bit()


func back_bit() -> int:
	return LEFT if facing > 0 else RIGHT


func forward_bit() -> int:
	return RIGHT if facing > 0 else LEFT


func blocks(height: HitData.Height) -> bool:
	if not holding_back() or not state in [S.IDLE, S.WALK, S.CROUCH, S.BLOCK, S.BLOCKSTUN]:
		return false
	var low := held & DOWN != 0
	return not (height == HitData.Height.LOW and not low) and not (height == HitData.Height.OVERHEAD and low)


func snapshot() -> Array:
	return [pos, vel, facing, state, timer, health, wins, invulnerable, meter, attack.id if attack else &"",
		frame, contact, jump_dir, chain, combo, juggle, status.id if status else &"", status_left, held,
		since.values(), used.values()].map(func(v: Variant) -> Variant: return String(v) if v is StringName else v)
