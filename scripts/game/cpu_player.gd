class_name CpuPlayer extends RefCounted
## Computer opponent. It only produces the same input bits a player does, so every rule applies to it.
## Difficulty changes how often it makes the right choice, never damage or speed.

const F = preload("res://scripts/combat/fighter_state.gd")
const S := F.S

const LEVELS: Array[Dictionary] = [
	{name = "INTERN", pause = 26, guard = 0.25, combo = 0.25, anti_air = 0.1, attack = 0.35, special = 0.12, throw = 0.05},
	{name = "MANAGER", pause = 15, guard = 0.55, combo = 0.6, anti_air = 0.4, attack = 0.55, special = 0.2, throw = 0.12},
	{name = "C-SUITE", pause = 8, guard = 0.82, combo = 0.9, anti_air = 0.8, attack = 0.7, special = 0.25, throw = 0.2},
]

# Directions relative to the opponent, turned into LEFT and RIGHT when sent.
const TOWARD := 1 << 10
const AWAY := 1 << 11

var _me: int
var _level: Dictionary
var _rng := RandomNumberGenerator.new()
var _hold := 0
var _hold_left := 0
var _press := 0
var _pressed_last := false
var _wait := 30
var _judged_attack: AttackData  # already decided whether to guard this one
var _judged_shot: CombatSim.Projectile
var _judged_jump := false
var _followed := false


func _init(index: int, level: int, seed_value: int) -> void:
	_me = index
	_level = LEVELS[level]
	_rng.seed = seed_value


func think(sim: CombatSim) -> int:
	if sim.phase != CombatSim.Phase.FIGHT:
		return 0
	var me := sim.fighters[_me]
	var foe := sim.fighters[1 - _me]
	var gap := absi(foe.pos.x - me.pos.x)
	var free := me.state in [S.IDLE, S.WALK, S.CROUCH, S.BLOCK]

	_follow_up(me, foe)
	_defend(sim, me, foe, gap, free)
	if me.state == S.AIRBORNE and me.vel.y < 0 and gap < 1300 and me.pos.y < 1100:
		_press = F.HEAVY
	_wait -= 1
	if _wait <= 0 and free and _hold_left <= 0 and sim.hitstop == 0:
		_wait = _level.pause + _rng.randi_range(0, _level.pause)
		_decide(sim, me, foe, gap)

	var bits := 0
	if _hold_left > 0:
		_hold_left -= 1
		bits = _hold
	# A button must be released before it counts as pressed again.
	if _pressed_last:
		_pressed_last = false
	elif _press:
		bits |= _press
		_press = 0
		_pressed_last = true
	return _to_input(bits, foe.pos.x >= me.pos.x)


func _chance(p: float) -> bool:
	return _rng.randf() < p


func _move(bits: int, frames: int) -> void:
	_hold = bits
	_hold_left = frames


func _follow_up(me: FighterState, foe: FighterState) -> void:
	if me.attack == null or not me.contact:
		_followed = false
	elif not _followed:
		_followed = true
		if me.attack.cancel_into.is_empty() or not _chance(_level.combo):
			return
		if me.attack.id == &"heavy":
			_press = F.ULTIMATE if me.meter >= F.METER_MAX and foe.state == S.HITSTUN else F.SPECIAL
			if foe.status and me.data.attacks.has(&"special_forward"):
				_move(TOWARD, 16)  # a countdown is running: shorten it
		elif me.chain < 2 and _chance(0.5):
			_press = F.LIGHT
			_followed = false
		else:
			_press = F.HEAVY


func _defend(sim: CombatSim, me: FighterState, foe: FighterState, gap: int, free: bool) -> void:
	if not free:
		return
	if foe.attack == null:
		_judged_attack = null
	elif foe.attack != _judged_attack and sim.threatened[_me]:
		_judged_attack = foe.attack
		if not foe.attack.is_throw() and _chance(_level.guard):
			var low := foe.attack.hit and foe.attack.hit.height == HitData.Height.LOW
			_move(AWAY | (F.DOWN if low else 0), foe.attack.total())
			_press = 0
	for p in sim.projectiles:
		if p.owner == _me or p == _judged_shot:
			continue
		if p.data.velocity.x != 0 and sim.threatened[_me]:
			_judged_shot = p
			if _chance(_level.guard):
				_move(F.DOWN if _chance(0.5) else AWAY, 22)
		elif p.data.velocity.x == 0 and _hold & TOWARD and _hold_left > 0 and signi(p.pos.x - me.pos.x) == signi(foe.pos.x - me.pos.x) \
				and absi(p.pos.x - me.pos.x) < 1200:
			_judged_shot = p
			if _chance(_level.guard + 0.2):
				_move(TOWARD | F.UP, 6)
	if foe.pos.y == 0:
		_judged_jump = false
	elif not _judged_jump and foe.vel.y < 0 and gap < 1300:
		_judged_jump = true
		if _chance(_level.anti_air):
			_press = F.HEAVY | F.DOWN
		elif _chance(_level.guard):
			_move(AWAY, 20)


func _decide(sim: CombatSim, me: FighterState, foe: FighterState, gap: int) -> void:
	var urgent := me.status != null  # a deadline can only be cleared by attacking
	var has_shot := sim.projectiles.any(func(p: CombatSim.Projectile) -> bool: return p.owner == _me)
	if me.meter >= F.METER_MAX and gap < me.data.attacks[&"ultimate"].box.end.x - 200 and foe.pos.y == 0 \
			and _chance(_level.attack if foe.state in [S.ATTACK, S.DASH] else 0.04):
		_press = F.ULTIMATE
		return
	if not has_shot and not urgent and gap > 1500 and _chance(_level.special * (2.0 if gap > 2800 else 1.0)):
		_press = F.SPECIAL
		if foe.status and me.data.attacks.has(&"special_down"):
			_press |= F.DOWN  # a countdown is running: get in the way
		return
	if gap > 1500:
		var roll := _rng.randf()
		if roll < (0.45 if urgent else 0.18):
			_press = F.DASH
			_move(TOWARD, 2)
		elif roll < 0.6 and roll > 0.45 and gap < 3200:
			_move(TOWARD | F.UP, 6)
		elif roll < 0.9 or urgent:
			_move(TOWARD, _rng.randi_range(14, 32))
		else:
			_move(AWAY, 14)
		return
	if _chance(_level.throw * (3.0 if foe.state in [S.BLOCK, S.BLOCKSTUN] else 1.0)) and gap < 1000:
		_press = F.LIGHT | F.HEAVY
	elif _chance(minf(_level.attack + (0.3 if urgent else 0.0), 0.95)):
		_press = [F.LIGHT, F.LIGHT, F.DOWN | F.LIGHT, F.DOWN | F.LIGHT, F.HEAVY][_rng.randi_range(0, 4)]
	elif _chance(0.3):
		_press = F.DASH
		_move(AWAY, 2)
	else:
		_move(AWAY | (F.DOWN if _chance(0.5) else 0), 16)


static func _to_input(bits: int, foe_on_right: bool) -> int:
	var out := bits & 1023
	if bits & TOWARD:
		out |= F.RIGHT if foe_on_right else F.LEFT
	if bits & AWAY:
		out |= F.LEFT if foe_on_right else F.RIGHT
	return out
