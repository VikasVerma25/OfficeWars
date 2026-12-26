class_name ReplayCheck
## Plays seeded random inputs through the simulation. The same seed must give the
## same hash on every platform; the web build prints it when opened with ?selftest.


static func play(seed_value: int, steps: int) -> CombatSim:
	var sim := CombatSim.new(load("res://data/characters/project_manager.tres"), load("res://data/characters/developer.tres"))
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	var bits: Array[int] = [0, 0]
	for t in steps:
		for i in 2:
			if rng.randi_range(0, 5) == 0:
				bits[i] = random_bits(rng)
		sim.step(bits[0], bits[1])
	return sim


static func random_bits(rng: RandomNumberGenerator) -> int:
	return rng.randi() & rng.randi() & 511


static func fingerprint() -> String:
	var parts: Array[String] = []
	for s in 5:
		parts.append(str(play(s, 3000).state_hash()))
	return "-".join(parts)
