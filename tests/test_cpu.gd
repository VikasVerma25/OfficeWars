extends SceneTree
## godot --headless --path . -s tests/test_cpu.gd
## CPU-vs-CPU matches: they must finish, higher difficulty must win, and neither fighter may dominate.

const PM := "res://data/characters/project_manager.tres"
const DEV := "res://data/characters/developer.tres"
const LIMIT := 60 * 60 * 8

var failures := 0
var used: Dictionary[StringName, int] = {}


func _init() -> void:
	var better := 0
	for s in 12:
		var strong := s % 2
		var levels := [0, 0]
		levels[strong] = 2
		better += int(play(PM if s % 4 < 2 else DEV, DEV if s % 4 < 2 else PM, levels, s) == strong)
	report(better >= 10, "C-SUITE beat INTERN in %d of 12 matches" % better)
	var pm := 0
	for s in 24:
		pm += int(play(PM, DEV, [1, 1], 100 + s) == 0)
	report(pm >= 7 and pm <= 17, "PM won %d of 24 even matches" % pm)
	print("     events: ", used)
	for type: StringName in [&"block", &"grab", &"status_applied", &"status_expired", &"status_cleared", &"jump", &"dash", &"ultimate_hit"]:
		report(used.get(type, 0) > 0, "CPU matches include %s" % type)
	quit(1 if failures else 0)


func report(ok: bool, message: String) -> void:
	failures += int(not ok)
	print("ok   " if ok else "FAIL ", message)


func play(a: String, b: String, levels: Array, seed_value: int) -> int:
	var sim := CombatSim.new(load(a), load(b))
	var left := CpuPlayer.new(0, levels[0], seed_value)
	var right := CpuPlayer.new(1, levels[1], seed_value + 1000)
	for t in LIMIT:
		var bits := left.think(sim)
		sim.step(bits, right.think(sim))
		for e in sim.events:
			used[e.type] = used.get(e.type, 0) + 1
		if sim.phase == CombatSim.Phase.MATCH_END:
			return sim.winner
	report(false, "match %d never finished" % seed_value)
	return -1
