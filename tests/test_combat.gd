extends SceneTree
## godot --headless --path . -s tests/test_combat.gd

const F = preload("res://scripts/combat/fighter_state.gd")
const S := FighterState.S

var pm: CharacterData = load("res://data/characters/project_manager.tres")
var dev: CharacterData = load("res://data/characters/developer.tres")
var failures := 0


func _init() -> void:
	for test: Callable in [_data, _advantage, _combo, _guard, _chain, _highlow, _throws, _deadline, _hurry, _barrage, _invites, _trap, _meter, _ultimate, _rounds, _after_the_round, _walls, _determinism, _mirror, _no_infinites]:
		var before := failures
		test.call()
		print("%s %s" % ["ok  " if failures == before else "FAIL", test.get_method()])
	quit(1 if failures else 0)


func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		printerr("  ", message)


func fight(gap := 1000, a := pm, b := dev) -> CombatSim:
	var sim := CombatSim.new(a, b)
	while sim.phase == CombatSim.Phase.INTRO:
		sim.step(0, 0)
	sim.fighters[0].pos.x = -gap / 2
	sim.fighters[1].pos.x = gap / 2
	return sim


func run(sim: CombatSim, steps: int, a := 0, b := 0) -> Array[StringName]:
	var seen: Array[StringName] = []
	for t in steps:
		sim.step(a, b)
		for e in sim.events:
			seen.append(e.type)
	return seen


func _data() -> void:
	for c: CharacterData in [pm, dev]:
		for id: StringName in [&"light", &"heavy", &"low", &"rising", &"air", &"throw", &"special", &"ultimate"]:
			check(c.attacks.has(id) and c.attacks[id].id == id, "%s lacks %s" % [c.id, id])
		for a: AttackData in c.attacks.values():
			check(a.startup > 0 and a.active > 0 and a.recovery > 0, "%s/%s has empty phases" % [c.id, a.id])
			check(a.hit != null or a.projectile != null, "%s/%s does nothing" % [c.id, a.id])
			for into in a.cancel_into:
				check(c.attacks.has(into), "%s/%s cancels into unknown %s" % [c.id, a.id, into])


## Frames between the attacker and the defender becoming free, measured in play.
func measure(button: int, defence: int) -> int:
	var sim := fight()
	sim.step(button, defence)
	var free := [-1, -1]
	for t in 120:
		sim.step(0, defence)
		for i in 2:
			if free[i] < 0 and sim.hitstop == 0 and not sim.fighters[i].state in [S.ATTACK, S.HITSTUN, S.BLOCKSTUN]:
				if i == 0 or sim.fighters[0].contact or free[0] >= 0:
					free[i] = t
	return free[1] - free[0]


func _advantage() -> void:
	for row: Array in [[F.LIGHT, 0, 4], [F.LIGHT, F.RIGHT, 0], [F.HEAVY, 0, 1], [F.HEAVY, F.RIGHT, -8]]:
		var got := measure(row[0], row[1])
		check(got == row[2], "button %d vs defence %d: advantage %d, documented %d" % [row[0], row[1], got, row[2]])


func _combo() -> void:
	var sim := fight()
	sim.step(F.LIGHT, 0)
	run(sim, 7)
	sim.step(F.HEAVY, 0)
	run(sim, 26)
	sim.step(F.SPECIAL, 0)
	var best := 0
	for t in 60:
		sim.step(0, 0)
		best = maxi(best, sim.fighters[1].combo)
	check(best == 3, "light, heavy, special should be a 3-hit combo, got %d" % best)
	check(sim.fighters[1].status != null, "deadline should be attached")
	check(sim.fighters[1].health == 1000 - 40 - 81 - 40, "scaled damage wrong: %d" % sim.fighters[1].health)


func _guard() -> void:
	var sim := fight(1500)
	var start := sim.fighters[1].pos.x
	run(sim, 10, 0, F.RIGHT)
	check(sim.fighters[1].pos.x > start and sim.fighters[1].state == S.WALK, "holding back with no attack should walk")
	sim = fight(1500)
	sim.step(F.HEAVY, 0)
	run(sim, 5, 0, F.RIGHT)
	check(sim.fighters[1].state == S.BLOCK, "holding back near an attack should guard")


func _chain() -> void:
	var sim := fight(700)
	var lights := 0
	for t in 60:
		sim.step(F.LIGHT if t % 2 else 0, 0)
		for e in sim.events:
			lights += int(e.type == &"attack" and sim.fighters[0].chain > 1)
	check(sim.fighters[1].health < 1000 and lights >= 2 and sim.fighters[0].chain <= 3, "lights should chain up to three")


func _highlow() -> void:
	for row: Array in [[F.DOWN | F.LIGHT, F.RIGHT, true], [F.DOWN | F.LIGHT, F.RIGHT | F.DOWN, false], [F.HEAVY, F.RIGHT | F.DOWN, false]]:
		var sim := fight()
		sim.step(row[0], row[1])
		var seen := run(sim, 20, 0, row[1])
		check((&"hit" in seen) == row[2] and (&"block" in seen) != row[2], "high/low wrong for %s: %s" % [row, seen])
	for defence: int in [F.RIGHT, F.RIGHT | F.DOWN]:
		var sim := fight(700)
		run(sim, 6, F.UP, defence)
		run(sim, 24, 0, defence)
		sim.fighters[1].pos.x = sim.fighters[0].pos.x + 700
		sim.step(F.LIGHT, defence)
		var seen := run(sim, 15, 0, defence)
		check((&"hit" in seen) == (defence != F.RIGHT), "air attack vs %d: %s" % [defence, seen])


func _throws() -> void:
	var both := F.LIGHT | F.HEAVY
	var sim := fight(700)
	sim.step(both, F.RIGHT)
	var seen := run(sim, 40, 0, F.RIGHT)
	check(&"grab" in seen and sim.fighters[1].health == 890, "throw should beat block")
	sim = fight(700)
	sim.step(F.LIGHT, F.RIGHT)
	sim.step(both, F.RIGHT)
	check(&"grab" in run(sim, 20, 0, F.RIGHT), "buttons one frame apart should still throw")
	sim = fight(700)
	sim.step(both, 0)
	run(sim, 8)
	sim.step(0, both)
	seen = run(sim, 20)
	check(sim.fighters[1].health == 1000, "throw should be breakable")
	sim = fight(700)
	sim.step(both, both)
	seen = run(sim, 40)
	check(&"throw_break" in seen and sim.fighters[0].health + sim.fighters[1].health == 2000, "double throw should break")


func _deadline() -> void:
	var sim := fight(3000)
	sim.step(F.SPECIAL, 0)
	var seen := run(sim, 60)
	check(&"status_applied" in seen and sim.fighters[1].health == 950, "note should attach a deadline")
	seen = run(sim, 260)
	check(&"status_expired" in seen and sim.fighters[1].health == 830, "deadline should cost 120")
	sim = fight(3000)
	sim.step(F.SPECIAL, F.DOWN)
	check(not &"hit" in run(sim, 80, 0, F.DOWN), "crouching should duck the note")
	sim = fight(3000)
	sim.step(F.SPECIAL, 0)
	run(sim, 60)
	sim.fighters[1].pos.x = sim.fighters[0].pos.x + 900
	sim.step(0, F.LIGHT)
	check(&"status_cleared" in run(sim, 20), "landing a hit should clear the deadline")
	sim = fight(3000)
	sim.step(F.SPECIAL, 0)
	run(sim, 60, F.LEFT)
	sim.fighters[1].pos.x = sim.fighters[0].pos.x + 900
	sim.step(F.LEFT, F.LIGHT)
	check(not &"status_cleared" in run(sim, 20, F.LEFT), "a blocked hit should not clear it")


## Morgan 900 mm from Devin, who has a full deadline running.
func overdue() -> CombatSim:
	var sim := fight(900)
	sim.fighters[1].status = pm.attacks[&"special"].projectile.hit.status
	sim.fighters[1].status_left = 240
	return sim


func _hurry() -> void:
	for id: StringName in pm.attacks:
		var a := pm.attacks[id]
		var hit := a.hit if a.hit else a.projectile.hit
		check(hit.hurry > 0 or id == &"ultimate", "Morgan's %s ignores the deadline" % id)
	var idle := overdue()
	run(idle, 20)
	var sim := overdue()
	sim.step(F.HEAVY, 0)
	run(sim, 19 + 11)  # 11 frames of hit-stop
	check(idle.fighters[1].status_left - sim.fighters[1].status_left == 30, "a heavy should take 30 frames off the deadline")
	sim = overdue()
	sim.fighters[1].status_left = 25
	sim.step(F.HEAVY, 0)
	check(&"status_expired" in run(sim, 30), "hurrying past zero should set the deadline off")
	sim = overdue()
	sim.step(F.HEAVY, F.RIGHT)
	check(not &"status_hurried" in run(sim, 30, 0, F.RIGHT), "a blocked hit should not hurry the deadline")


func _barrage() -> void:
	var sim := overdue()
	sim.step(F.SPECIAL | F.RIGHT, 0)
	var seen := run(sim, 110)
	check(seen.count(&"hit") == 5 and seen.count(&"status_hurried") == 5, "the barrage should land five times: %s" % [seen])
	sim = fight(900)
	sim.step(F.SPECIAL | F.RIGHT, F.RIGHT)
	seen = run(sim, 110, 0, F.RIGHT)
	check(seen.count(&"block") == 5 and not &"hit" in seen, "holding guard should stop the whole barrage: %s" % [seen])
	sim = fight(3000, dev)
	sim.step(F.SPECIAL | F.RIGHT, 0)
	check(sim.fighters[0].attack.id == &"special", "Devin keeps one special in every direction")


func _invites() -> void:
	var sim := fight(5000)
	sim.step(F.SPECIAL | F.DOWN, 0)
	run(sim, 60)
	check(sim.projectiles.size() == 3, "three invites should hang in the air")
	check(&"hit" in run(sim, 80, 0, F.LEFT) and sim.projectiles.size() == 2, "walking into an invite should cost one")
	run(sim, 260)
	check(sim.projectiles.is_empty(), "invites should expire")


func _trap() -> void:
	var sim := fight(3000)
	sim.step(0, F.SPECIAL)
	run(sim, 60)
	check(sim.projectiles.size() == 1, "trap should wait on the floor")
	check(&"hit" in run(sim, 60, F.RIGHT), "walking onto the trap should hurt")
	check(sim.projectiles.is_empty(), "trap should be used up")


func _meter() -> void:
	var sim := fight()
	sim.step(F.HEAVY, 0)
	run(sim, 20)
	check(sim.fighters[0].meter == 180 and sim.fighters[1].meter == 90, "hit gave %d and %d power" % [sim.fighters[0].meter, sim.fighters[1].meter])
	sim = fight()
	sim.step(F.HEAVY, F.RIGHT)
	run(sim, 20, 0, F.RIGHT)
	check(sim.fighters[0].meter == 40 and sim.fighters[1].meter == 40, "a blocked hit should give both 40")
	sim.fighters[0].gain(9999)
	check(sim.fighters[0].meter == F.METER_MAX, "power should stop at three bars")


## Fighter 0 performs an ultimate against fighter 1, who holds `defence`.
func ultimate(who: CharacterData, gap: int, defence := 0, power := F.METER_MAX) -> CombatSim:
	var sim := fight(gap, who)
	sim.fighters[0].meter = power
	sim.step(F.ULTIMATE, defence)
	return sim


func _ultimate() -> void:
	check(ultimate(dev, 1500, 0, F.METER_MAX - 1).fighters[0].attack == null, "needs all three bars")
	var sim := ultimate(dev, 2500)
	check(sim.fighters[0].meter == 0 and sim.hitstop == 45, "should spend the meter and freeze the fight")
	var clock := sim.clock
	var seen := run(sim, 300)
	check(seen.count(&"ultimate_beat") == 5 and &"ultimate_end" in seen, "scene didn't play out: %s" % [seen])
	check(sim.fighters[1].health == 700, "ultimate should cost 300, left %d" % sim.fighters[1].health)
	check(clock - sim.clock < 120, "the clock should wait during the scene")
	check(sim.fighters[0].meter == 0, "an ultimate shouldn't refill its own meter")
	sim = ultimate(dev, 2500, F.RIGHT)
	seen = run(sim, 100, 0, F.RIGHT)
	check(&"block" in seen and sim.fighters[1].health == 1000, "guarding should stop it")
	sim = ultimate(dev, 2500)
	run(sim, 44)
	check(not &"ultimate_hit" in run(sim, 40, 0, F.UP), "jumping should avoid it")
	sim = ultimate(dev, 2500)
	sim.fighters[1].health = 60
	seen = run(sim, 280)
	check(seen.count(&"ultimate_beat") == 5 and &"round_end" in seen, "only the last blow should win the round")
	sim = ultimate(pm, 1000)
	sim.fighters[1].status = pm.attacks[&"special"].projectile.hit.status
	sim.fighters[1].status_left = 200
	seen = run(sim, 280)
	check(&"status_expired" in seen and sim.fighters[1].health == 1000 - 310 - 120, "the review should set off the deadline")
	check(&"ultimate_hit" in run(ultimate(pm, 3300), 100), "the review should reach as far as a deployment")
	sim = ultimate(pm, 3000, F.RIGHT)
	check(&"block" in run(sim, 100, 0, F.RIGHT), "guarding should stop the review")
	sim = ultimate(pm, 3000)
	run(sim, 44)
	check(not &"ultimate_hit" in run(sim, 40, 0, F.UP), "jumping should avoid the review")
	sim = fight(1000, pm)
	sim.fighters[0].meter = F.METER_MAX
	sim.step(F.HEAVY, 0)
	run(sim, 14)
	sim.step(F.ULTIMATE, 0)
	check(&"ultimate_hit" in run(sim, 90, 0, F.RIGHT), "Morgan's heavy into ultimate should be a true combo")
	# Confirmed from a heavy hit, the main way to land it.
	sim = fight(1000, dev)
	sim.fighters[0].meter = F.METER_MAX
	sim.step(F.HEAVY, 0)
	run(sim, 14)
	sim.step(F.ULTIMATE, 0)
	seen = run(sim, 90, 0, F.RIGHT)
	check(&"ultimate_hit" in seen, "heavy into ultimate should be a true combo")
	# Both at once: neither side may be favoured.
	sim = fight(1500, dev)
	for f in sim.fighters:
		f.meter = F.METER_MAX
	sim.step(F.ULTIMATE, F.ULTIMATE)
	run(sim, 300)
	check(sim.fighters[0].health == sim.fighters[1].health, "simultaneous ultimates should be even")


func _rounds() -> void:
	var sim := fight()
	for r in 2:
		while sim.phase == CombatSim.Phase.INTRO:
			sim.step(0, 0)
		sim.fighters[1].health = 10
		sim.fighters[0].pos.x = -500
		sim.fighters[1].pos.x = 500
		sim.step(F.LIGHT, 0)
		run(sim, 250)
	check(sim.phase == CombatSim.Phase.MATCH_END and sim.winner == 0 and sim.fighters[0].wins == 2, "two K.O.s should win the match")
	sim = fight(4000)
	sim.fighters[0].health = 500
	sim.clock = 1
	sim.step(0, 0)
	check(sim.winner == 1, "time out should favour higher health")
	sim = fight(4000)
	sim.clock = 1
	sim.step(0, 0)
	check(sim.winner == -1 and sim.fighters[0].wins + sim.fighters[1].wins == 0, "equal health at time out is a draw")


## Nothing left over from the fight may hurt anyone once the round is decided.
func _after_the_round() -> void:
	var sim := fight(3000)
	sim.step(0, F.SPECIAL)
	run(sim, 60)
	sim.fighters[0].health = 10
	sim.fighters[1].health = 0
	sim.step(0, 0)
	sim.projectiles[0].pos.x = sim.fighters[0].pos.x
	run(sim, 60)
	check(sim.winner == 0 and sim.fighters[0].health == 10, "the loser's trap hurt the winner")

	sim = fight(1000)
	sim.fighters[0].health = 500
	sim.clock = 2
	sim.step(F.LIGHT, 0)
	run(sim, 60)
	check(sim.winner == 1 and sim.fighters[1].health == 1000, "an attack landed after time ran out")

	sim = fight(700)
	sim.fighters[0].health = 500
	sim.step(F.LIGHT | F.HEAVY, 0)
	while sim.fighters[1].state != S.THROWN:
		sim.step(0, 0)
	sim.clock = 1
	run(sim, 60)
	check(sim.winner == 1 and sim.fighters[1].health == 1000 and sim.fighters[1].state == S.IDLE, "a throw finished after time ran out")


func _walls() -> void:
	for s in 6:
		var sim := CombatSim.new(pm, dev)
		var rng := RandomNumberGenerator.new()
		rng.seed = 100 + s
		var bits := [0, 0]
		for t in 3000:
			for i in 2:
				if rng.randi_range(0, 5) == 0:
					bits[i] = ReplayCheck.random_bits(rng)
			sim.step(bits[0], bits[1])
			var a := sim.fighters[0]
			var b := sim.fighters[1]
			if absi(a.pos.x) > 6000 or absi(b.pos.x) > 6000 or absi(a.pos.x - b.pos.x) > 7000 or mini(a.pos.y, b.pos.y) < 0:
				check(false, "out of bounds at seed %d step %d: %s %s" % [s, t, a.pos, b.pos])
				return


func _determinism() -> void:
	var first := ReplayCheck.fingerprint()
	check(first == ReplayCheck.fingerprint(), "same inputs gave different results")
	check(ReplayCheck.play(1, 3000).state_hash() != ReplayCheck.play(2, 3000).state_hash(), "hash ignores the fight")
	print("     fingerprint ", first)


func _mirror() -> void:
	for s in 12:
		var one := CombatSim.new(pm, dev)
		var two := CombatSim.new(dev, pm)
		var rng := RandomNumberGenerator.new()
		rng.seed = s
		var bits := [0, 0]
		for t in 3000:
			for i in 2:
				if rng.randi_range(0, 5) == 0:
					bits[i] = ReplayCheck.random_bits(rng)
			one.step(bits[0], bits[1])
			two.step(_flip(bits[1]), _flip(bits[0]))
			for i in 2:
				var a := one.fighters[i]
				var b := two.fighters[1 - i]
				if a.pos != Vector2i(-b.pos.x, b.pos.y) or a.health != b.health or a.state != b.state:
					check(false, "sides differ at seed %d step %d: %s/%s vs %s/%s" % [s, t, a.pos, a.state, b.pos, b.state])
					return


func _flip(bits: int) -> int:
	return bits & ~3 | (bits & 1) << 1 | (bits & 2) >> 1


## Mashes random attacks at a passive opponent, cornered and midscreen, looking for endless combos.
func _no_infinites() -> void:
	var longest := 0
	for c: CharacterData in [pm, dev]:
		for s in 40:
			var sim := fight(900, c, dev)
			if s % 2:
				sim.fighters[0].pos.x = 5100
				sim.fighters[1].pos.x = 6000
			var rng := RandomNumberGenerator.new()
			rng.seed = s
			var bits := 0
			for t in 1200:
				if rng.randi_range(0, 3) == 0:
					bits = [0, F.LIGHT, F.HEAVY, F.SPECIAL, F.DOWN | F.LIGHT, F.DOWN | F.HEAVY, F.RIGHT, F.RIGHT | F.DASH][rng.randi_range(0, 7)]
				sim.step(bits, 0)
				longest = maxi(longest, sim.fighters[1].combo)
	print("     longest combo found: ", longest)
	check(longest <= 10, "combo of %d hits suggests an infinite" % longest)
