class_name CombatSim extends RefCounted
## The whole fight as a deterministic, integer-only simulation.
## Views read its state and `events`; nothing outside may write to it.

const S := FighterState.S

enum Phase { INTRO, FIGHT, ROUND_END, MATCH_END }

const WALL := 6000
const MAX_SEPARATION := 7000
const BODY_HALF := 300
const BODY_HEIGHT := 1200
const START_X := 1500
const FRICTION := 5

const PREJUMP := 4
const DASH_FRAMES := 16
const DASH_SPEED := 130
const BACKDASH_FRAMES := 18
const BACKDASH_SPEED := 110
const BACKDASH_INVULNERABLE := 6
const KNOCKDOWN := 40
const THROW_BREAK := 8
const THROW_INPUT := 3
const AIR_POP := 110
const MAX_JUGGLE := 3
const MAX_LIGHTS := 3
const GUARD_MARGIN := 700  ## holding back guards instead of walking when an attack is this close to reaching

# Power meter. A whole round of fighting fills roughly two of the three bars.
const METER_DEALT := 2  ## per point of damage
const METER_BLOCK := 40

const INTRO_FRAMES := 100
const ROUND_END_FRAMES := 200
const ROUND_FRAMES := 60 * 60
const WINS_NEEDED := 2


class Projectile:
	var data: ProjectileData
	var owner: int
	var pos: Vector2i
	var facing: int
	var age := 0

	func box() -> Rect2i:
		var b := FighterState.mirrored(data.box, facing)
		return Rect2i(pos + b.position, b.size)


var fighters: Array[FighterState] = []
var projectiles: Array[Projectile] = []
var events: Array[Dictionary] = []
var phase := Phase.INTRO
var phase_timer := 0
var clock := 0
var round_number := 0
var winner := -1  ## of the last round, -1 for a draw
var hitstop := 0
var cinematic_by := -1  ## who is playing out an ultimate, or -1
var cinematic_frame := 0
var threatened: Array[bool] = [false, false]


func _init(a: CharacterData, b: CharacterData) -> void:
	for data: CharacterData in [a, b]:
		var f := FighterState.new()
		f.data = data
		fighters.append(f)
	_start_round()


func step(input_a: int, input_b: int) -> void:
	events.clear()
	var frozen := hitstop > 0
	fighters[0].read_input(input_a, not frozen)
	fighters[1].read_input(input_b, not frozen)
	if frozen:
		hitstop -= 1
		return
	if cinematic_by >= 0:
		_step_cinematic()
		return
	var before := [fighters[0].meter, fighters[1].meter]
	_step_fight()
	for i in 2:
		if fighters[i].meter == FighterState.METER_MAX and before[i] < FighterState.METER_MAX:
			_emit(&"meter_full", i)


func _step_fight() -> void:
	if phase == Phase.MATCH_END:
		return
	if phase == Phase.INTRO:
		phase_timer -= 1
		if phase_timer == 0:
			phase = Phase.FIGHT
			_emit(&"fight", -1)
		return

	# Before either fighter acts, so both leave a broken throw on the same frame.
	for f in fighters:
		if f.state == S.THROWN and f.pressed_both(THROW_BREAK):
			_break_throw()
	threatened = [_is_threatened(0), _is_threatened(1)]
	for i in 2:
		_advance(i)
	_move()
	_step_projectiles()
	if phase == Phase.FIGHT:  # once the round is decided, nothing can hurt the winner
		_resolve_contacts()
		_step_statuses()
		clock -= 1
		_check_round_end()
	else:
		phase_timer -= 1
		if phase_timer == 0:
			if maxi(fighters[0].wins, fighters[1].wins) >= WINS_NEEDED:
				phase = Phase.MATCH_END
				_emit(&"match_end", winner)
			else:
				_start_round()


func state_hash() -> int:
	var all: Array = [phase, phase_timer, clock, round_number, winner, hitstop, cinematic_by, cinematic_frame]
	for f in fighters:
		all.append(f.snapshot())
	for p in projectiles:
		all.append([String(p.data.id), p.owner, p.pos, p.facing, p.age])
	return var_to_str(all).hash()


func _emit(type: StringName, who: int, extra := {}) -> void:
	extra.type = type
	extra.who = who
	events.append(extra)


func _start_round() -> void:
	round_number += 1
	phase = Phase.INTRO
	phase_timer = INTRO_FRAMES
	clock = ROUND_FRAMES
	winner = -1
	projectiles.clear()
	fighters[0].reset(-START_X, 1)
	fighters[1].reset(START_X, -1)
	_emit(&"round_start", -1)


## An opposing attack or projectile is close enough that holding back should mean guarding.
func _is_threatened(i: int) -> bool:
	var f := fighters[i]
	var foe := fighters[1 - i]
	var gap := absi(foe.pos.x - f.pos.x)
	if foe.attack and foe.attack.hit and foe.frame < foe.attack.startup + foe.attack.active \
			and gap < foe.attack.box.end.x + GUARD_MARGIN:
		return true
	for p in projectiles:
		var to_me := f.pos.x - p.pos.x
		if p.owner != i and p.data.velocity.x != 0 and signi(to_me) == p.facing and absi(to_me) < 2000:
			return true
	return false


# --- Choosing actions -------------------------------------------------------

func _advance(i: int) -> void:
	var f := fighters[i]
	f.invulnerable = maxi(f.invulnerable - 1, 0)
	match f.state:
		S.IDLE, S.WALK, S.CROUCH, S.BLOCK:
			_act(i)
		S.AIRBORNE:
			if _wants(f, &"air"):
				_start_attack(i, &"air")
		S.ATTACK:
			_advance_attack(i)
		S.PREJUMP:
			if f.timer == 0:
				f.state = S.AIRBORNE
				f.vel = Vector2i(f.data.jump_velocity.x * f.jump_dir, f.data.jump_velocity.y)
				_emit(&"jump", i)
			else:
				f.timer -= 1
		S.THROWN:
			if f.timer == 0:
				_finish_throw(i)
			else:
				f.timer -= 1
		S.DASH, S.BLOCKSTUN, S.HITSTUN, S.KNOCKDOWN:
			if f.timer > 0:
				f.timer -= 1
			elif f.health <= 0:
				f.state = S.KO
			else:
				f.to_neutral()
				_act(i)


func _act(i: int) -> void:
	var f := fighters[i]
	f.vel = Vector2i.ZERO
	f.state = S.IDLE
	var side := signi(fighters[1 - i].pos.x - f.pos.x)
	if side != 0:
		f.facing = side
	if phase != Phase.FIGHT:
		return

	for id: StringName in [&"ultimate", &"throw", &"special_down", &"special_forward", &"special", &"rising", &"heavy", &"low", &"light"]:
		if _wants(f, id):
			_start_attack(i, id)
			return
	var dir := int(f.held & FighterState.RIGHT != 0) - int(f.held & FighterState.LEFT != 0)
	if f.buffered(FighterState.DASH):
		f.used[FighterState.DASH] = true
		var forward := dir != -f.facing
		f.state = S.DASH
		f.timer = (DASH_FRAMES if forward else BACKDASH_FRAMES) - 1
		f.vel.x = f.facing * (DASH_SPEED if forward else -BACKDASH_SPEED)
		f.invulnerable = 0 if forward else BACKDASH_INVULNERABLE
		_emit(&"dash", i)
	elif f.held & FighterState.UP:
		f.state = S.PREJUMP
		f.timer = PREJUMP - 1
		f.jump_dir = dir
	elif threatened[i] and f.holding_back():
		f.state = S.BLOCK
	elif f.held & FighterState.DOWN:
		f.state = S.CROUCH
	elif dir != 0:
		f.state = S.WALK
		f.vel.x = dir * (f.data.walk_speed if dir == f.facing else f.data.back_speed)


func _wants(f: FighterState, id: StringName) -> bool:
	var down := f.held & FighterState.DOWN != 0
	match id:
		&"ultimate": return f.buffered(FighterState.ULTIMATE) and f.data.attacks.has(id) and f.meter >= f.data.attacks[id].cost
		&"throw": return f.pressed_both(THROW_INPUT) and (f.buffered(FighterState.LIGHT) or f.buffered(FighterState.HEAVY))
		&"special": return f.buffered(FighterState.SPECIAL)
		&"special_down": return f.buffered(FighterState.SPECIAL) and down and f.data.attacks.has(id)
		&"special_forward": return f.buffered(FighterState.SPECIAL) and f.held & f.forward_bit() and f.data.attacks.has(id)
		&"heavy": return f.buffered(FighterState.HEAVY) and not down
		&"rising": return f.buffered(FighterState.HEAVY) and down
		&"light": return f.buffered(FighterState.LIGHT) and not down
		&"low": return f.buffered(FighterState.LIGHT) and down
		&"air": return f.buffered(FighterState.LIGHT) or f.buffered(FighterState.HEAVY)
	return false


func _start_attack(i: int, id: StringName, cancelling := false) -> void:
	var f := fighters[i]
	f.attack = f.data.attacks[id]
	f.state = S.ATTACK
	f.frame = 0
	f.contact = false
	f.chain = f.chain + 1 if cancelling else 1
	if f.pos.y == 0:
		f.vel = Vector2i(f.facing * f.attack.lunge, 0)
	if id == &"ultimate":
		f.used[FighterState.ULTIMATE] = true
		f.meter -= f.attack.cost
		f.invulnerable = f.attack.startup + f.attack.active
		hitstop = maxi(hitstop, f.attack.freeze)
	elif id.begins_with("special"):
		f.used[FighterState.SPECIAL] = true
	else:
		f.used[FighterState.LIGHT] = true
		f.used[FighterState.HEAVY] = true
	_emit(&"attack", i, {id = id})


func _advance_attack(i: int) -> void:
	var f := fighters[i]
	if f.contact and f.frame <= f.attack.cancel_to:
		for id in f.attack.cancel_into:
			if id in [&"light", &"low"] and f.chain >= MAX_LIGHTS:
				continue
			if _wants(f, id):
				_start_attack(i, id, true)
				return
	# Two buttons rarely land on the same frame, so a fresh strike can still become a throw.
	if f.pos.y == 0 and not f.contact and f.frame < THROW_INPUT and not f.attack.is_throw() \
			and f.attack.id != &"ultimate" and not f.attack.id.begins_with("special") and f.pressed_both(THROW_INPUT):
		_start_attack(i, &"throw")
		return
	f.frame += 1
	if f.attack.rehit and f.is_active() and (f.frame - f.attack.startup) % f.attack.rehit == 0:
		f.contact = false
	if f.frame == f.attack.startup and f.attack.projectile:
		_spawn(i, f.attack.projectile)
	if f.frame >= f.attack.total():
		f.to_neutral()
		if f.state == S.IDLE:
			_act(i)


# --- Movement ---------------------------------------------------------------

func _move() -> void:
	var before := [fighters[0].pos.x, fighters[1].pos.x]
	for i in 2:
		var f := fighters[i]
		if f.state == S.THROWN:
			continue
		f.pos.x += f.vel.x
		if f.pos.y > 0 or f.vel.y > 0:
			f.pos.y += f.vel.y
			f.vel.y -= f.data.gravity
			if f.pos.y <= 0:
				_land(i)
		elif f.state in [S.ATTACK, S.HITSTUN, S.BLOCKSTUN, S.KNOCKDOWN, S.KO]:
			f.vel.x -= signi(f.vel.x) * mini(FRICTION, absi(f.vel.x))
		f.pos.x = clampi(f.pos.x, -WALL, WALL)

	var a := fighters[0]
	var b := fighters[1]
	var excess := absi(a.pos.x - b.pos.x) - MAX_SEPARATION
	if excess > 0:
		var side := signi(b.pos.x - a.pos.x)
		a.pos.x += side * clampi((before[0] - a.pos.x) * side, 0, excess)
		b.pos.x -= side * clampi((b.pos.x - before[1]) * side, 0, excess)
	_separate(a, b)


func _separate(a: FighterState, b: FighterState) -> void:
	for f: FighterState in [a, b]:
		if f.state in [S.LAUNCHED, S.KNOCKDOWN, S.KO]:
			return
	var overlap := 2 * BODY_HALF - absi(a.pos.x - b.pos.x)
	if overlap <= 0 or absi(a.pos.y - b.pos.y) >= BODY_HEIGHT:
		return
	var side := signi(b.pos.x - a.pos.x)
	if side == 0:
		side = a.facing
	@warning_ignore("integer_division")
	var each := (overlap + 1) / 2
	a.pos.x = clampi(a.pos.x - side * each, -WALL, WALL)
	b.pos.x = clampi(b.pos.x + side * each, -WALL, WALL)
	# Someone is against the wall: the other gives way.
	var left := 2 * BODY_HALF - absi(a.pos.x - b.pos.x)
	if left > 0:
		if absi(a.pos.x) == WALL:
			b.pos.x += side * left
		else:
			a.pos.x -= side * left


func _land(i: int) -> void:
	var f := fighters[i]
	f.pos.y = 0
	f.vel = Vector2i.ZERO
	_emit(&"land", i)
	if f.state == S.LAUNCHED:
		f.state = S.KNOCKDOWN
		f.timer = KNOCKDOWN
	else:
		f.to_neutral()


# --- Contacts ---------------------------------------------------------------

func _spawn(i: int, data: ProjectileData) -> void:
	projectiles = projectiles.filter(func(p: Projectile) -> bool: return p.owner != i)
	var f := fighters[i]
	for n in data.count:
		var p := Projectile.new()
		p.data = data
		p.owner = i
		p.facing = f.facing
		var at := data.spawn_offset + data.spacing * n
		p.pos = f.pos + Vector2i(at.x * f.facing, at.y)
		projectiles.append(p)
	_emit(&"spawn", i, {id = data.id, pos = projectiles[-1].pos})


func _step_projectiles() -> void:
	for p in projectiles:
		p.age += 1
		p.pos += Vector2i(p.data.velocity.x * p.facing, p.data.velocity.y)
	projectiles = projectiles.filter(func(p: Projectile) -> bool:
		return p.age < p.data.lifetime and absi(p.pos.x) <= WALL + 1000)


## Finds every contact first, then applies them, so neither player gets priority.
func _resolve_contacts() -> void:
	var strikes: Array[int] = []
	var throws: Array[int] = []
	for i in 2:
		var f := fighters[i]
		var foe := fighters[1 - i]
		if not f.is_active() or f.contact or f.attack.hit == null or not f.hitbox().intersects(foe.hurtbox()):
			continue
		if f.attack.is_throw():
			if foe.can_be_thrown():
				throws.append(i)
		elif foe.can_be_struck():
			strikes.append(i)
	var landed := projectiles.filter(func(p: Projectile) -> bool:
		var foe := fighters[1 - p.owner]
		return p.age >= p.data.arm_frames and foe.can_be_struck() and p.box().intersects(foe.hurtbox()))

	var hits: Array[Callable] = []
	for i in strikes:
		var f := fighters[i]
		f.contact = true
		hits.append(_apply_hit.bind(i, f.attack.hit, f.facing, true, fighters[1 - i].blocks(f.attack.hit.height)))
	for p: Projectile in landed:
		projectiles.erase(p)
		var foe := fighters[1 - p.owner]
		var dir := signi(p.data.velocity.x) * p.facing
		if dir == 0:
			dir = -foe.facing
		hits.append(_apply_hit.bind(p.owner, p.data.hit, dir, false, foe.blocks(p.data.hit.height)))
	for h in hits:
		h.call()

	# A strike landing on the same frame beats a throw.
	if throws.size() == 2:
		_break_throw()
	elif throws.size() == 1 and hits.is_empty():
		var foe := fighters[1 - throws[0]]
		fighters[throws[0]].contact = true
		foe.state = S.THROWN
		foe.attack = null
		foe.timer = THROW_BREAK
		foe.vel = Vector2i.ZERO
		_emit(&"grab", throws[0])


func _apply_hit(i: int, hit: HitData, dir: int, melee: bool, blocked: bool) -> void:
	var f := fighters[i]
	var foe := fighters[1 - i]
	if cinematic_by >= 0:
		return
	hitstop = maxi(hitstop, hit.hitstop)
	if melee and absi(foe.pos.x) == WALL and f.pos.y == 0:
		f.vel.x = -dir * hit.knockback.x
	if blocked:
		foe.state = S.BLOCKSTUN
		foe.timer = hit.blockstun
		foe.vel = Vector2i(dir * hit.knockback.x, 0)
		foe.gain(METER_BLOCK)
		f.gain(METER_BLOCK)
		_emit(&"block", 1 - i, {pos = _impact_point(foe, dir)})
		return
	if melee and f.attack and f.attack.cinematic:
		_start_cinematic(i)
		return
	_hurt(1 - i, hit, dir, true)
	_landed_hit(i)
	if hit.status and foe.status == null and foe.health > 0:
		foe.status = hit.status
		foe.status_left = hit.status.duration
		_emit(&"status_applied", 1 - i, {id = hit.status.id})


func _landed_hit(i: int) -> void:
	var f := fighters[i]
	if f.status and f.status.cleared_when_holder_lands_hit:
		_emit(&"status_cleared", i, {id = f.status.id})
		f.status = null
		f.status_left = 0


func _hurt(i: int, hit: HitData, dir: int, scaled: bool) -> void:
	var f := fighters[i]
	var damage := _scaled(f, hit.damage) if scaled else hit.damage
	f.health = maxi(f.health - damage, 0)
	f.gain(damage)
	var foe := fighters[1 - i]
	if not (foe.attack and foe.attack.id == &"ultimate"):
		foe.gain(damage * METER_DEALT)
	f.combo += 1
	if hit.hurry and f.status:
		f.status_left = maxi(f.status_left - hit.hurry, 1)
		_emit(&"status_hurried", i)
	f.attack = null
	if hit.launches or f.pos.y > 0 or f.health == 0:
		f.state = S.LAUNCHED
		f.juggle += 1
		f.vel = Vector2i(dir * hit.knockback.x, hit.knockback.y if hit.launches else AIR_POP)
	else:
		f.state = S.HITSTUN
		f.timer = maxi(hit.hitstun - maxi(f.combo - 6, 0), 1)
		f.vel = Vector2i(dir * hit.knockback.x, 0)
	_emit(&"hit", i, {damage = damage, combo = f.combo, heavy = hit.hitstop >= 10, pos = _impact_point(f, dir)})


## Each hit of a combo does 10% less, down to 30%.
func _scaled(f: FighterState, damage: int) -> int:
	@warning_ignore("integer_division")
	return damage * maxi(100 - 10 * f.combo, 30) / 100


func _impact_point(f: FighterState, dir: int) -> Vector2i:
	var box := f.hurtbox()
	return Vector2i(f.pos.x - dir * 250, box.position.y + box.size.y * 7 / 10)


func _finish_throw(i: int) -> void:
	if phase != Phase.FIGHT and fighters[i].health > 0:
		fighters[i].to_neutral()
		return
	var thrower := fighters[1 - i]
	_hurt(i, thrower.data.attacks[&"throw"].hit, thrower.facing, true)
	hitstop = maxi(hitstop, thrower.data.attacks[&"throw"].hit.hitstop)
	_landed_hit(1 - i)


func _break_throw() -> void:
	for f in fighters:
		f.attack = null
		f.state = S.BLOCKSTUN
		f.timer = 16
		f.vel = Vector2i(-f.facing * 80, 0)
	_emit(&"throw_break", -1)


# --- Ultimates --------------------------------------------------------------

## Index of the fighter performing an ultimate, or -1.
func ultimate_by() -> int:
	for i in 2:
		if fighters[i].attack and fighters[i].attack.id == &"ultimate":
			return i
	return -1


func _start_cinematic(i: int) -> void:
	var foe := fighters[1 - i]
	cinematic_by = i
	cinematic_frame = 0
	foe.state = S.THROWN
	foe.attack = null
	foe.vel = Vector2i.ZERO
	_landed_hit(i)
	_emit(&"ultimate_hit", i)


## Plays out a landed ultimate. Everything else, including the clock, waits.
func _step_cinematic() -> void:
	var i := cinematic_by
	var f := fighters[i]
	var foe := fighters[1 - i]
	cinematic_frame += 1
	for beat in f.attack.beats:
		if beat.x == cinematic_frame:
			foe.health = maxi(foe.health - _scaled(foe, beat.y), 1)  # only the last blow can win
			_emit(&"ultimate_beat", 1 - i, {pos = _impact_point(foe, f.facing)})
	if cinematic_frame < f.attack.cinematic:
		return
	cinematic_by = -1
	if foe.status:
		foe.health = maxi(foe.health - foe.status.on_expire.damage, 1)
		_emit(&"status_expired", 1 - i, {id = foe.status.id})
		foe.status = null
		foe.status_left = 0
	_hurt(1 - i, f.attack.hit, f.facing, true)
	hitstop = maxi(hitstop, f.attack.hit.hitstop)
	_emit(&"ultimate_end", i)


# --- Statuses and rounds ----------------------------------------------------

func _step_statuses() -> void:
	for i in 2:
		var f := fighters[i]
		if f.status == null:
			continue
		f.status_left -= 1
		if f.status_left > 0:
			continue
		var status := f.status
		f.status = null
		_emit(&"status_expired", i, {id = status.id})
		if f.state in [S.THROWN, S.KNOCKDOWN]:
			f.health = maxi(f.health - status.on_expire.damage, 0)
		else:
			_hurt(i, status.on_expire, -f.facing, false)
		hitstop = maxi(hitstop, status.on_expire.hitstop)


func _check_round_end() -> void:
	var a := fighters[0].health
	var b := fighters[1].health
	if a > 0 and b > 0 and clock > 0:
		return
	winner = -1 if a == b else (0 if a > b else 1)
	if winner >= 0:
		fighters[winner].wins += 1
	phase = Phase.ROUND_END
	phase_timer = ROUND_END_FRAMES
	_emit(&"round_end", winner, {ko = a == 0 or b == 0})
