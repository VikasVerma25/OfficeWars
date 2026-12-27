extends SceneTree
## The approved look and movement, described in docs/APPROVED_LOOK.md. Plays the real game move by move.
## godot --headless --path . -s tests/test_look.gd
## A failure here means something approved has changed. Don't loosen a check without the owner's agreement.

const F = preload("res://scripts/combat/fighter_state.gd")
const STEP := 1.0 / 60.0
const ART := "res://assets/characters/developer/"

## What one fighter looked like on one frame.
class Look:
	var picture: StringName
	var tilt: float  ## degrees, backwards is positive
	var lift: float
	var trail: bool
	var in_front: bool

var game: Node
var failures := 0


func _initialize() -> void:
	game = load("res://scenes/match.tscn").instantiate()
	root.add_child(game)
	game.set_process(false)
	game.set_physics_process(false)
	_run.call_deferred()


func _run() -> void:
	for test: Callable in [_drawings, _solid_body, _head_sizes, _attacks, _hit_reaction, _launch, _knockout, _movement, _shadows, _office,
			_impact, _camera, _blue_and_red, _own_glow, _portraits, _power_meter, _hud_states, _every_fighter_fits_the_hud, _sounds, _ultimate,
			_morgan_drawings, _morgan_keeps_one_size, _morgan_moves, _morgan_stays_upright, _morgan_falls_like_a_plank, _morgan_effects, _morgan_ultimate, _ultimates_take_their_time, _fighter_select, _pause_menu, _key_line, _calm_up_close, _fills_the_window]:
		var before := failures
		test.call()
		print("%s %s" % ["ok  " if failures == before else "FAIL", test.get_method()])
	game.free()
	quit(1 if failures else 0)


func check(ok: bool, message: String) -> void:
	if not ok:
		failures += 1
		printerr("  ", message)


## A fresh training fight between blue and red Devin.
func fight(gap := 1000, as_dev := true, keep_rival := false) -> void:
	game.player = 1 if as_dev else 0
	if game.rival == game.player or not keep_rival:
		game.rival = 2 if as_dev else 1
	game._start(true)
	play(130)
	game.sim.fighters[0].pos.x = -gap / 2
	game.sim.fighters[1].pos.x = gap / 2
	for v: FighterView in game._views:
		v.snap()
	play(40)


## Holds `bits` for two frames, then lets go. Returns what fighter `who` looked like on every frame.
func play(frames: int, bits := 0, who := 0, hold := 2) -> Array[Look]:
	var seen: Array[Look] = []
	for t in frames:
		game._controls._held = bits if t < hold else 0
		game._physics_process(STEP)
		game._process(STEP)
		for i in 2:
			_keeps_proportions(figure(i))
		var s := figure(who)
		var look := Look.new()
		look.picture = s._picture
		look.tilt = rad_to_deg(s.rotation.z) * game.sim.fighters[who].facing
		look.lift = s.position.y
		look.trail = s._ghost.visible
		look.in_front = s.sorting_offset > figure(1 - who).sorting_offset
		seen.append(look)
	return seen


func figure(i: int) -> SpriteFigure:
	return game._views[i]._sprite


## Checked on every frame of every test: no stretching, no growing, no stepping towards the camera.
func _keeps_proportions(s: SpriteFigure) -> void:
	var size: float = s._sizes().get(s._picture, 1.0)
	var wide := absf(s.scale.x) / size
	var tall := s.scale.y / size
	if absf(wide - 1) > 0.11 or absf(tall - 1) > 0.11:
		check(false, "%s is stretched: %.2f wide, %.2f tall" % [s._picture, wide, tall])
	if not is_equal_approx(s.global_position.z, 0.3):
		check(false, "%s moved towards the camera and looks bigger" % s._picture)


func shows(seen: Array[Look], picture: StringName) -> bool:
	return seen.any(func(l: Look) -> bool: return l.picture == picture)


## True when the pictures appear in this order, whatever comes between them.
func in_order(seen: Array[Look], pictures: Array) -> bool:
	var next := 0
	for l in seen:
		if next < pictures.size() and l.picture == pictures[next]:
			next += 1
	return next == pictures.size()


func most(seen: Array[Look], value: Callable) -> float:
	return seen.map(value).max()


# --- Drawings ---------------------------------------------------------------

func _drawings() -> void:
	for pose: StringName in FighterView.POSES:
		var picture: StringName = SpriteFigure.BORROWED.get(pose, pose)
		check(picture in SpriteFigure.DRAWN and ResourceLoader.exists(ART + picture + ".png"), "no drawing for %s" % pose)
	check(not SpriteFigure.SHADER.contains("void vertex"), "the drawing is being bent or stretched by its shader")


## The victory T-shirt and sleeve once turned see-through.
func _solid_body() -> void:
	var image := Image.load_from_file(ProjectSettings.globalize_path(ART + "win.png"))
	for at: Vector2i in [Vector2i(420, 360), Vector2i(430, 380), Vector2i(435, 400), Vector2i(420, 430)]:
		check(image.get_pixelv(at).a > 0.95, "see-through chest at %s in win.png" % at)


## Sizes that keep the head equal across drawings. Redrawing a pose means measuring its head again.
func _head_sizes() -> void:
	var approved := {&"light_hit": 0.89, &"low_hit": 0.89, &"heavy_wind": 0.95, &"heavy_hit": 0.91, &"rising_hit": 0.95,
		&"air_hit": 0.9, &"throw_hit": 0.86, &"special_hit": 0.77, &"intro": 0.92, &"win": 0.76, &"down": 0.78}
	for picture: StringName in SpriteFigure.DRAWN:
		check(is_equal_approx(SpriteFigure.RESIZE.get(picture, 1.0), approved.get(picture, 1.0)), "%s changed size" % picture)


# --- Movement ---------------------------------------------------------------

func _attacks() -> void:
	var moves := {
		&"light": [F.LIGHT, [&"walk_b", &"light_hit", &"idle"]],
		&"heavy": [F.HEAVY, [&"heavy_wind", &"heavy_hit", &"idle"]],
		&"low": [F.DOWN | F.LIGHT, [&"crouch", &"low_hit", &"crouch", &"idle"]],
		&"rising": [F.DOWN | F.HEAVY, [&"crouch", &"rising_hit", &"idle"]],
		&"special": [F.SPECIAL, [&"crouch", &"special_hit", &"idle"]],
		&"throw": [F.LIGHT | F.HEAVY, [&"walk_a", &"throw_hit", &"idle"]],
	}
	for id: StringName in moves:
		fight()
		var seen := play(90, moves[id][0])
		check(in_order(seen, moves[id][1]), "%s doesn't show %s" % [id, moves[id][1]])
		var hit: Array = seen.filter(func(l: Look) -> bool: return l.picture == id + "_hit")
		check(hit.any(func(l: Look) -> bool: return l.trail), "%s has no after-image" % id)
		check(hit.all(func(l: Look) -> bool: return l.in_front), "%s is hidden behind its target" % id)
		if id == &"heavy":
			check(most(seen, func(l: Look) -> float: return l.tilt) > 2.0, "heavy doesn't lean back first")
		if id == &"rising":
			check(most(seen, func(l: Look) -> float: return l.lift) > 0.25, "rising doesn't leave the floor")


func _hit_reaction() -> void:
	fight()
	var seen := play(60, F.LIGHT, 1)
	var back := most(seen, func(l: Look) -> float: return l.tilt)
	check(shows(seen, &"hurt"), "no hurt drawing")
	check(back > 3.0 and back < 12.0, "leans back %.1f degrees when hit" % back)
	check(seen[-1].picture == &"idle" and absf(seen[-1].tilt) < 2.0, "doesn't recover to the guard")


func _launch() -> void:
	fight()
	var seen := play(170, F.DOWN | F.HEAVY, 1)
	check(in_order(seen, [&"hurt", &"down", &"crouch", &"idle"]), "doesn't fly, land, get up and stand")
	check(most(seen, func(l: Look) -> float: return l.tilt) > 80.0, "doesn't tumble through the air")
	var floored := seen.filter(func(l: Look) -> bool: return l.picture == &"down")
	check(most(floored, func(l: Look) -> float: return l.lift) > 0.1, "doesn't bounce on landing")
	check(absf(floored[-1].lift) < 0.05 and absf(floored[-1].tilt) < 3.0, "doesn't come to rest flat")


func _knockout() -> void:
	fight()
	game.sim.fighters[1].health = 5
	var loser := play(190, F.HEAVY, 1)
	var winner := play(1)
	check(in_order(loser, [&"hurt", &"down"]), "the loser doesn't fly and fall")
	check(most(loser, func(l: Look) -> float: return l.tilt) > 80.0, "the loser doesn't tumble")
	check(shows(winner, &"win"), "the winner doesn't sit down with the laptop")


func _movement() -> void:
	fight(3000)
	check(in_order(play(60, F.RIGHT, 0, 60), [&"walk_a", &"idle", &"walk_b", &"idle"]), "walking doesn't step through the guard")
	fight(3000)
	var forward := play(12, F.DASH)
	check(shows(forward, &"dash") and forward.any(func(l: Look) -> bool: return l.trail), "no dash drawing with after-image")
	fight(3000)
	var back := play(12, F.DASH | F.LEFT)
	check(shows(back, &"jump") and not shows(back, &"dash"), "back-dash shows the forward dash")
	fight(3000)
	check(in_order(play(70, F.UP), [&"crouch", &"jump", &"idle"]), "jump doesn't crouch, rise and land")
	fight(3000)
	play(14, F.UP)
	check(shows(play(20, F.LIGHT), &"air_hit"), "no air attack drawing")


# --- Effects ----------------------------------------------------------------

func _shadows() -> void:
	for picture: StringName in SpriteFigure.DRAWN:
		check(SpriteFigure.FOOTPRINT.has(picture), "no shadow size for %s" % picture)
	fight()
	var shadow: MeshInstance3D = game._stage._shadows[0]
	var dark := func() -> float: return shadow.get_instance_shader_parameter(&"opacity")
	var guard := shadow.scale
	var guard_dark: float = dark.call()
	var f: F = game.sim.fighters[0]
	play(1, F.UP)
	while f.pos.y < 900:
		play(1)
	check(dark.call() < guard_dark * 0.8, "the shadow does not fade in the air")
	check(shadow.get_instance_shader_parameter(&"softness") > 0.8, "the shadow does not blur in the air")
	while f.pos.y > 0:
		play(1)
	play(2)
	check(dark.call() > guard_dark + 0.05, "landing does not darken the shadow")
	play(40)
	check(is_equal_approx(dark.call(), guard_dark) and absf(shadow.scale.x - guard.x) < 0.02, "the shadow does not settle after landing")
	f.state = F.S.KO
	play(60)
	check(shadow.scale.x > guard.x * 1.1 and shadow.scale.z < guard.z * 0.8, "a fallen fighter's shadow is not wide and flat")


## The office reacts only when the fight gives it a reason, and only near where that happened.
func _office() -> void:
	fight()
	var o: CornerOffice = game._stage._office
	var a: F = game.sim.fighters[0]
	var b: F = game.sim.fighters[1]
	var flying := func(bits: Array) -> bool: return bits.any(func(bit: CornerOffice.Bit) -> bool: return bit.age < 1.0)
	play(200)
	check(not o._spilled and o._damage.max() == 0 and not flying.call(o._notes + o._papers + o._leaves), "the office reacts to nothing")

	for side: int in [1, -1]:
		a.pos.x = side * 5100
		b.pos.x = side * CombatSim.WALL
		play(20)
		game.sim._start_attack(0, &"heavy")
		play(40)
		check(flying.call(o._papers if side > 0 else o._notes) and flying.call(o._leaves), "nothing falls at wall %d" % side)
		check(not flying.call(o._notes if side > 0 else o._papers), "the wrong side of the office reacts")
		play(260)

	check(not o._spilled, "the coffee fell without a fall nearby")
	a.pos.x = 1000
	b.pos.x = 2000
	play(60)
	b.state = F.S.LAUNCHED
	b.pos.y = 300
	play(60)
	check(not o._spilled, "a distant fall spilled the coffee")
	a.pos.x = 0
	b.pos.x = -1500
	play(90)
	b.state = F.S.LAUNCHED
	b.pos.y = 300
	play(60)
	check(o._spilled, "a fall beside the coffee doesn't spill it")

	o.react({type = &"ultimate_end", who = 0}, game.sim)
	check(o._damage.max() == 1 and o._crashing == [false, true], "an ultimate leaves no damage by its victim")
	var pane := o._damage.find(1)
	for other in CornerOffice.PANES:
		var spot := o.behind(b.pos.x / 1000.0)
		check(absf(CornerOffice.PANES[pane].x - spot) <= absf(other.x - spot), "the wrong window cracked")
	for lasting: Node3D in o._floor_cracks + o._cracks + o._branches + [o._puddle]:
		check(lasting.get_parent() == o._wall, "%s slides across the painting when the camera moves" % lasting)
	fight()
	check(not o._spilled and o._damage.max() == 0, "a new match starts in a damaged office")


func _impact() -> void:
	fight()
	var stage: StageView = game._stage
	var burst_before := stage._next_spark
	var flashed := false
	var shook := false
	for t in 14:
		play(1, F.HEAVY if t < 2 else 0)
		flashed = flashed or game._views[1]._flash > 0.5
		shook = shook or stage._shake > 0.2
	check(stage._next_spark != burst_before, "no impact effect")
	check(flashed, "the fighter doesn't flash when hit")
	check(shook, "the camera doesn't shake on a heavy hit")
	for s in stage._sparks:
		check(s.particle_flag_align_y, "sparks don't point the way they fly")
		check(s.get_child_count() == 1 and s.get_child(0).sorting_offset > 1.0, "no star flash in front of the fighters")


func _camera() -> void:
	var near: Array[float] = []
	for gap: int in [900, 2500, 4500]:
		fight(gap)
		play(60)
		near.append(game._stage._distance)
	check(near.max() - near.min() < 0.05, "the camera zooms at normal range: %s" % [near])
	fight(6800)
	play(60)
	check(game._stage._distance > near[0] + 0.5, "distant fighters leave the screen")


# --- Blue and red versions --------------------------------------------------

## Everyone who can be picked leaves a glow behind their attacks, in a colour nobody else has.
func _own_glow() -> void:
	var colours: Array[Color] = []
	for i in game.fighters.size():
		game.player = i
		game.rival = (i + 1) % game.fighters.size()
		game._start(true)
		play(130)
		var who: String = game.fighters[i].display_name
		var glow: Color = figure(0)._ghost_shader.get_shader_parameter(&"tint")
		check(glow.a >= 0.6, "%s has no coloured glow" % who)
		for other in colours:
			check(Vector3(glow.r - other.r, glow.g - other.g, glow.b - other.b).length() > 0.3, "%s shares a glow colour" % who)
		colours.append(glow)
		check(play(20, F.LIGHT).any(func(l: Look) -> bool: return l.trail), "%s attacks without a glow" % who)


func _blue_and_red() -> void:
	fight(3400)
	check(game.sim.fighters[1].data.display_name == "NIGHT-SHIFT DEVIN", "red Devin is missing")
	for i in 2:
		game.sim._start_attack(i, &"special")
	play(20)
	for i in 2:
		var bug: Sprite3D = game._stage._shots[i].get_child(0)
		var parts := {"fighter": figure(i)._shader, "after-image": figure(i)._ghost_shader,
			"bug": bug.material_override, "portrait": game._hud._portraits[i].material}
		for part: String in parts:
			var paint: ShaderMaterial = parts[part]
			check(paint.get_shader_parameter(&"alternate") == (i == 1), "%s Devin's %s has the wrong colours" % [["blue", "red"][i], part])
			check(paint.shader.code.contains(SpriteFigure.RECOLOUR), "%s doesn't use the shared colours" % part)


func _power_meter() -> void:
	fight()
	game.training = false
	for i in 2:
		game.sim.fighters[i].meter = 1500
	play(1)
	for i in 2:
		var widths: Array = game._hud._powers[i].map(func(r: ColorRect) -> float: return r.offset_right - r.offset_left)
		check(widths == [92.0, 46.0, 0.0], "half-full power shows as %s" % [widths])
		check(game._hud._power_labels[i].text == "POWER", "says ready too early")
	game.sim.fighters[0].meter = F.METER_MAX
	play(1)
	check("ULTIMATE" in game._hud._power_labels[0].text, "doesn't say when the ultimate is ready")


## Bars hide part of their picture and never squeeze it; badges, diamonds and callouts follow the fight.
func _hud_states() -> void:
	fight()
	var hud: Hud = game._hud
	for i in 2:
		var f: F = game.sim.fighters[i]
		var bar: ColorRect = hud._bars[i]
		var centre_end := func() -> float: return bar.offset_right if i == 0 else bar.offset_left
		var before: float = centre_end.call()
		for part: float in [0.5, 0.2]:
			f.health = int(f.data.health * part)
			f.wins = 1
			play(1)
			check(is_equal_approx(bar.size.x, Hud.FULL * part), "health bar shows %s at %s" % [bar.size.x / Hud.FULL, part])
			check(is_equal_approx(bar.get_child(0).size.x, Hud.FULL), "the health picture is squeezed")
			check(is_equal_approx(centre_end.call(), before), "health drains away from the centre")
			check((bar.get_child(0).texture.atlas == Hud.HEALTH_LOW) == (part <= Hud.LOW), "wrong health colour at %s" % part)
			check(hud._badges[i].visible == (part <= Hud.LOW), "wrong warning badge at %s" % part)
		check(hud._wins[i].map(func(d: TextureRect) -> bool: return d.texture == Hud.QUARTER_WON[i]) == [true, false], "wrong quarters won")
	# A knocked out fighter never leaves the combo that beat them.
	for i in 2:
		game.sim.fighters[i].health = 0
		game.sim.fighters[i].combo = 1
		hud._ghosts[i].size.x = Hud.FULL
	play(90)
	for i in 2:
		check(hud._ghosts[i].size.x < 1.0, "a knocked out fighter's health bar does not empty")
	check(hud._quarter.text == "Q3", "wrong quarter")
	for wins in 3:
		game.sim.fighters[0].wins = wins
		game.sim.fighters[1].wins = 0
		game._on_event({type = &"round_start", who = -1})
		var picture: String = hud._shout_art[0].texture.resource_path.get_file()
		check(picture == ["quarter_1.png", "quarter_2.png", "final_quarter.png"][wins], "quarter %d opens with %s" % [wins + 1, picture])
	for who in [1, 0, -1]:
		for ko in [true, false]:
			game._on_event({type = &"round_end", who = who, ko = ko})
			check(hud._shout_art[0].texture != null and hud._big.text != "", "the round ends without its picture or caption")
		if who >= 0:
			game._on_event({type = &"match_end", who = who})
			check(hud._shout_art[0].visible and hud._shout_art[1].visible, "the match ends without its result")


## Whatever a new fighter needs on screen, besides their drawings.
func _every_fighter_fits_the_hud() -> void:
	var names: Array[String] = ["NIGHT-SHIFT DEVIN"]
	for file in ResourceLoader.list_directory("res://data/characters"):
		var data := load("res://data/characters/" + file) as CharacterData
		if data == null:
			continue
		names.append(data.display_name)
		check(ResourceLoader.exists("res://assets/characters/%s/face_neutral.png" % data.id), "%s has no portrait" % data.id)
		check(game.ENDINGS.has(data.id), "%s's ultimate has no ending in match.gd" % data.id)
	check(names.size() > 2, "no fighters found")
	for text in names:
		var width := Hud.DISPLAY.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 25).x
		check(width <= 200, "'%s' is too long for the name plate" % text)


## Every sound exists, the announcer says what the picture shows, and music follows the match.
func _sounds() -> void:
	var stage: StageView = game._stage
	for id in StageView.SOUNDS:
		check(stage._streams[id] != null, "sound '%s' is missing" % id)
	for id: StringName in StageView.MUSIC:
		check(StageView.MUSIC[id].loop == (id in [&"title", &"arena"]), "'%s' loops wrongly" % id)
	var said := func(event: Dictionary) -> String:
		game._on_event(event)
		return stage._players[posmod(stage._next_player - 1, stage._players.size())].stream.resource_path.get_file().get_basename()
	fight()
	check(stage._music.stream == StageView.MUSIC.arena, "the fight has the wrong music")
	game._pause()
	check(stage._music.stream_paused, "music plays on while paused")
	game._start(true)
	check(not stage._music.stream_paused, "music stays paused after a restart")
	for wins in 3:
		game.sim.fighters[0].wins = wins
		check(said.call({type = &"round_start", who = -1}) == game.QUARTERS[wins], "the announcer names the wrong quarter")
	check(said.call({type = &"fight", who = -1}) == "fight", "nobody says fight")
	check(said.call({type = &"round_end", who = 0, ko = true}) == "perfect", "nobody says perfect")
	game.sim.fighters[0].health -= 1
	check(said.call({type = &"round_end", who = 0, ko = true}) == "ko", "nobody says K.O.")
	check(said.call({type = &"round_end", who = 0, ko = false}) == "time_up", "nobody says time up")
	check(said.call({type = &"match_end", who = 0}) == "you_win" and stage._music.stream == StageView.MUSIC.victory, "wrong sound for a win")
	check(said.call({type = &"match_end", who = 1}) == "you_lose" and stage._music.stream == StageView.MUSIC.defeat, "wrong sound for a loss")


## Devin's scene: eyes, float and type, wave, a world of its own, stall at 99%, the punch, then the office again.
func _ultimate() -> void:
	for by in 2:
		fight(2400)
		game.sim._start_attack(by, &"ultimate")
		var seen := {}
		var drawn := {}
		var scene: ProductionDeployment = game._stage._ultimate.deployment
		var hud: Hud = game._hud
		for t in 420:
			play(1)
			var sim: CombatSim = game.sim
			if sim.ultimate_by() == by:
				drawn[figure(by)._picture] = true
			if hud._scene.visible and hud._cutin.visible and hud._cutin.flip_h == (by == 1):
				seen.eyes = true
			if figure(by)._picture == &"ult_type" and figure(by).position.y > 0.3:
				seen.floats = true
			if sim.hitstop > 0 and sim.cinematic_by < 0 and game._stage._mood.x > 0.8:
				seen.darkens = true
			if scene._beam.visible:
				seen.wave = scene._beam.material_override.get_shader_parameter(&"alternate") == (by == 1)
				if scene._beam.sorting_offset >= figure(1 - by).sorting_offset:
					seen.hidden = true
			if sim.cinematic_by == by:
				if scene._world.visible and figure(1 - by)._shader.get_shader_parameter(&"glitch") > 0.35:
					seen.world = true
				if "99%" in hud._scene_text.text and hud._scene.visible:
					seen.stalls = seen.get("stalls", 0) + 1
				if "100%" in hud._scene_text.text and figure(by)._picture == &"ult_punch":
					seen.punch = true
				if hud._deploy_bar.visible and hud._deploy_bar.material.get_shader_parameter(&"alternate") == (by == 1):
					seen.bar = true
			elif seen.has("stalls") and hud._white.color.a > 0.3 and scene._blast.visible:
				seen.blast = true
		for part: String in ["eyes", "floats", "darkens", "wave", "world", "punch", "bar", "blast"]:
			check(seen.get(part, false), "%s Devin's ultimate: '%s' is missing or wrong" % [["blue", "red"][by], part])
		check(not seen.has("hidden"), "the wave hides the opponent")
		for picture: StringName in SpriteFigure.DRAWN:
			check(not picture.begins_with("ult_") or drawn.has(picture), "the ultimate never shows %s" % picture)
		check(seen.get("stalls", 0) >= 50, "the bar doesn't stick at 99%")
		check(not game._stage._music.stream_paused, "the music stays silent after the wait")
		check(game._stage._mood.length() < 0.05 and not hud._scene.visible and not scene._world.visible and hud._power_row.modulate.a == 1,
				"the office doesn't return to normal")


func _portraits() -> void:
	fight()
	var face := func(i: int) -> String: return game._hud._portraits[i].texture.resource_path.get_file()
	check(face.call(0) == "face_neutral.png", "calm portrait missing")
	var seen: Array[String] = []
	for t in 40:
		play(1, F.DOWN | F.HEAVY if t < 2 else 0)
		seen.append_array([face.call(0), face.call(1)])
	check("face_angry.png" in seen and "face_shocked.png" in seen, "portraits don't react to the fight")


# --- Morgan: a different body, with none of Devin's motion ------------------

func _morgan_drawings() -> void:
	fight(1000, false)
	check(figure(0) is MorganFigure and not figure(1) is MorganFigure, "Morgan shares Devin's figure")
	for pose: StringName in FighterView.POSES + [&"special_forward_wind", &"special_forward_hit", &"special_down_wind", &"special_down_hit"]:
		if not pose.begins_with("ultimate"):  # QuarterlyReview picks those
			check(figure(0).draws(pose), "Morgan has no drawing for %s" % pose)
	for picture: StringName in MorganFigure.FEET:
		check(figure(0)._textures[picture] != null, "%s.png is missing" % picture)
	var tall := func(file: String) -> float:
		var image := Image.load_from_file(ProjectSettings.globalize_path("res://assets/characters/" + file))
		return float(image.get_used_rect().size.y) / image.get_height()
	var taller: float = tall.call("project_manager/idle.png") / tall.call("developer/ult_done.png")
	check(taller > 1.0 and taller < 1.08, "Morgan is %.2f times as tall as Devin standing up" % taller)


## The size rule: whatever Morgan does, sole to hair is always the same. Lying down, it is measured along the floor.
func _morgan_keeps_one_size() -> void:
	var standing: Array[StringName] = [&"idle", &"walk_a", &"walk_pass", &"walk_b", &"walk_pass_b", &"glance", &"jump", &"dash", &"back_dash", &"block", &"hurt",
		&"light_wind", &"light_hit", &"light_end", &"low_wind", &"low_hit", &"low_end", &"rising_hit", &"rising_end", &"throw_wind", &"throw_end",
		&"special_wind", &"special_down_wind", &"special_down_hit", &"intro", &"win",
		&"ult_glasses", &"ult_lift", &"ult_raise", &"ult_present", &"ult_questions", &"ult_watch", &"ult_sky"]
	for picture: StringName in standing + [&"down", &"lose"]:
		var image := _on_canvas(picture)
		var size := float(image.get_used_rect().size.x)
		if picture in standing:
			size = SpriteFigure.FEET_Y - _hair(image)
		# Pointed toes and a head thrown back really do make a body longer.
		var allowed := 0.05 if picture in [&"jump", &"ult_sky"] else 0.025
		check(absf(size / MorganFigure.HEIGHT - 1) < allowed, "%s is %.0f pixels tall, Morgan is %.0f" % [picture, size, MorganFigure.HEIGHT])
	# Swapped on the spot while Morgan stands and checks the watch, so even a small step shows.
	var glance := (SpriteFigure.FEET_Y - _hair(_on_canvas(&"glance"))) / (SpriteFigure.FEET_Y - _hair(_on_canvas(&"idle")))
	check(absf(glance - 1) < 0.01, "Morgan changes size when checking the watch: %.3f" % glance)
	# Bent and airborne poses have no full height to measure. These were matched to the guard's head.
	var bent := {&"crouch": 366, &"block_low": 331, &"get_up": 374, &"tired": 470, &"hurt_body": 423, &"fall": 266,
		&"heavy_wind": 428, &"heavy_hit": 401, &"heavy_end": 388, &"rising_wind": 376, &"air_wind": 426, &"air_hit": 294,
		&"air_end": 299, &"throw_hit": 398, &"special_hit": 444, &"special_forward_wind": 432, &"special_forward_hit": 376, &"ult_point": 254,
		&"taunt": 450}
	for picture: StringName in bent:
		var image := _on_canvas(picture)
		check(absf(image.get_used_rect().size.y / float(bent[picture]) - 1) < 0.02, "%s changed size" % picture)
	for picture: StringName in MorganFigure.FEET:
		check(picture in standing or bent.has(picture) or picture in [&"down", &"lose"], "nobody measured %s" % picture)


## Close-up drawings have more pixels; all are measured on the same canvas.
func _on_canvas(picture: StringName) -> Image:
	var image := Image.load_from_file(ProjectSettings.globalize_path("res://assets/characters/project_manager/%s.png" % picture))
	image.resize(int(SpriteFigure.CANVAS.x), int(SpriteFigure.CANVAS.y))
	return image


## Topmost row with hair in it, so that raised hands don't count.
func _hair(image: Image) -> int:
	for y in image.get_height():
		var brown := 0
		for x in range(330, 600):
			var c := image.get_pixel(x, y)
			brown += int(c.a > 0.8 and c.r < 0.5 and c.r > c.b * 1.15 and c.g > c.r * 0.5)
		if brown >= 5:
			return y
	return image.get_height()


func _morgan_moves() -> void:
	var moves := {
		&"light": [F.LIGHT, [&"light_wind", &"light_hit", &"light_end", &"idle"]],
		&"heavy": [F.HEAVY, [&"heavy_wind", &"heavy_hit", &"heavy_end", &"idle"]],
		&"low": [F.DOWN | F.LIGHT, [&"low_wind", &"low_hit", &"low_end", &"idle"]],
		&"rising": [F.DOWN | F.HEAVY, [&"rising_wind", &"rising_hit", &"rising_end", &"idle"]],
		&"throw": [F.LIGHT | F.HEAVY, [&"throw_wind", &"throw_hit", &"throw_end", &"idle"]],
		&"special": [F.SPECIAL, [&"special_wind", &"special_hit", &"idle"]],
		&"special_forward": [F.SPECIAL | F.RIGHT, [&"special_forward_wind", &"special_forward_hit", &"special_forward_wind", &"special_forward_hit", &"idle"]],
		&"special_down": [F.SPECIAL | F.DOWN, [&"special_down_wind", &"special_down_hit", &"idle"]],
	}
	for id: StringName in moves:
		fight(1000, false)
		check(in_order(play(140, moves[id][0]), moves[id][1]), "Morgan's %s doesn't show %s" % [id, moves[id][1]])
	fight(3400, false)
	check(in_order(play(110, F.RIGHT, 0, 110), [&"walk_a", &"walk_pass", &"walk_b", &"walk_pass_b"]), "Morgan doesn't stride heel to toe")
	fight(3000, false)
	check(shows(play(12, F.DASH), &"dash"), "no glide forward")
	fight(3000, false)
	check(shows(play(12, F.DASH | F.LEFT), &"back_dash"), "no polite step back")
	fight(3000, false)
	check(shows(play(300), &"glance"), "Morgan never checks the watch")


func _morgan_stays_upright() -> void:
	fight(3400, false)
	for bits: int in [F.RIGHT, F.UP, F.DASH]:
		var seen := play(60, bits, 0, 30)
		check(most(seen, func(l: Look) -> float: return absf(l.tilt)) < 0.5 and most(seen, func(l: Look) -> float: return l.lift) < 0.01,
				"Morgan bobs or leans while moving (input %d)" % bits)
	fight(1000, false)
	game.sim._start_attack(1, &"light")
	var seen := play(60)
	var back := most(seen, func(l: Look) -> float: return l.tilt)
	check(back >= 3.0 and back <= 6.0, "Morgan leans back %.1f degrees when hit" % back)
	check(absf(seen[-1].tilt) < 0.5, "Morgan doesn't straighten up")


func _morgan_falls_like_a_plank() -> void:
	fight(1000, false)
	game.sim._start_attack(1, &"rising")
	var seen := play(170)
	check(in_order(seen, [&"fall", &"down", &"get_up", &"idle"]), "Morgan doesn't fall, lie and straighten the tie")
	check(most(seen, func(l: Look) -> float: return absf(l.tilt)) < 15.0, "Morgan tumbles like Devin")
	var floored := seen.filter(func(l: Look) -> bool: return l.picture == &"down")
	check(most(floored, func(l: Look) -> float: return absf(l.lift)) < 0.1, "Morgan bounces")
	fight(1000, false)
	game.sim.fighters[0].health = 5
	game.sim._start_attack(1, &"heavy")
	check(shows(play(150), &"lose"), "a beaten Morgan doesn't check the watch")


func _morgan_effects() -> void:
	fight(1000, false)
	var stage: StageView = game._stage
	var pages := false
	var clock := false
	for t in 25:
		play(1, F.HEAVY if t < 2 else 0)
		pages = pages or figure(0)._pages.any(func(p: MorganFigure.Page) -> bool: return p.node.visible)
		for s in stage._sparks:
			clock = clock or not s.get_child(0).visible
	check(pages, "no calendar pages behind Morgan's attack")
	check(clock, "Morgan's hits don't show the clock")
	fight(5000, false)
	play(60, F.SPECIAL | F.DOWN)
	check(stage._shots.filter(func(n: Node3D) -> bool: return n != null).size() == 3, "three invites aren't on screen")
	fight(1000, false)
	game.sim.fighters[0].health = 200
	play(1)
	check(game._hud._portraits[0].texture.resource_path.get_file() == "face_fake_smile.png", "Morgan doesn't smile wider near defeat")


func _morgan_ultimate() -> void:
	fight(1000, false)
	game.sim._start_attack(0, &"ultimate")
	var review: QuarterlyReview = game._stage._ultimate.review
	var seen: Array[Look] = []
	var most_columns := 0
	var parts := {}
	for t in 420:
		seen.append_array(play(1))
		most_columns = maxi(most_columns, review._columns.filter(func(c: MeshInstance3D) -> bool: return c.visible).size())
		for part: String in ["world", "wave", "aura_back", "face", "hand", "trail", "cracks", "hit", "blast", "ring"]:
			if review.get("_" + part).visible:
				parts[part] = true
		if game._hud._scene.visible and game._hud._slide.visible and game._hud._deploy_bar.texture == Hud.REVIEW_FULL:
			parts.bar = true
		if game._hud._scene_text.text == "Any questions?" and figure(0)._picture == &"ult_questions":
			parts.questions = true
		if review._arrow.visible and review._arrow.position.y < game._stage._look.y + game._stage._distance * 0.36:
			parts.arrow = true  # and most of it is on screen
		if game._hud._cutin.visible and game._hud._scene.visible:
			parts.eyes = true
	check(in_order(seen, [&"ult_glasses", &"ult_lift", &"ult_raise", &"ult_lift", &"ult_present", &"ult_questions",
		&"ult_watch", &"ult_sky", &"ult_point", &"throw_end", &"idle"]), "the review is acted out wrongly")
	check(most_columns == 5, "only %d of 5 columns rose" % most_columns)
	for part: String in ["world", "wave", "aura_back", "face", "hand", "trail", "cracks", "hit", "blast", "ring", "arrow", "eyes", "bar", "questions"]:
		check(parts.has(part), "Morgan's ultimate: no %s" % part)
	check(not review._world.visible and game._stage._mood.length() < 0.05, "the office doesn't return after the review")


## The show is slower than the fight, but the attack itself isn't, or it would be easier to avoid.
func _ultimates_take_their_time() -> void:
	for dev: bool in [true, false]:
		fight(1600, dev)
		game.sim._start_attack(0, &"ultimate")
		var attack: AttackData = game.sim.fighters[0].attack
		var ticks := {gathering = 0, travelling = 0, scene = 0}
		for t in 420:
			var sim: CombatSim = game.sim
			if sim.cinematic_by == 0:
				ticks.scene += int(sim.hitstop == 0)
			elif sim.ultimate_by() == 0 and ticks.scene == 0:
				ticks["gathering" if sim.hitstop > 0 else "travelling"] += 1
			play(1)
		check(absf(ticks.gathering * 0.75 - attack.freeze) < 2 and absf(ticks.scene * 0.75 - attack.cinematic) < 2, "wrong pace: %s" % ticks)
		check(ticks.travelling <= attack.startup + attack.active, "the attack travels in slow motion: %s" % ticks)


## The first screen: every pair can meet, nobody meets themselves, and the picture always matches the fight.
func _fighter_select() -> void:
	var select: FighterSelect = game._hud.select
	game.player = 0
	game.rival = 1
	game._show_title()
	var met := {}
	for turn in 3:
		for again in 2:
			var names := [game.fighters[game.player].display_name, game.fighters[game.rival].display_name]
			met[names] = true
			check(names[0] != names[1], "%s would fight themselves" % names[0])
			check([select._names[0].text, select._names[1].text] == names, "the names don't match the choice")
			for i in 2:
				check(select._names[i].get_minimum_size().x <= select._plates[i].size.x - 100, "%s doesn't fit its plate" % names[i])
			var tags := range(FighterSelect.SLOTS).filter(func(i: int) -> bool: return select._card_tags[i].visible)
			check(tags.size() == 2 and game.player in tags and game.rival in tags, "the wrong cards are marked: %s" % [tags])
			game._title_key(KEY_R)
		game._title_key(KEY_RIGHT)
	check(met.size() == 6, "only %d of 6 pairs can meet" % met.size())
	check(select.mouse_filter == Control.MOUSE_FILTER_IGNORE, "a click beside the buttons is swallowed")
	select._frames[2].gui_input.emit(_click())
	check(game.player == 2 and game.rival != 2, "clicking a card doesn't pick that fighter")
	check(select._frames[3].mouse_filter == Control.MOUSE_FILTER_IGNORE, "a locked card can be clicked")
	game._title_key(KEY_7)
	check(game.player == 2, "a locked fighter was picked")
	var before: int = game.rival
	select._plates[1].gui_input.emit(_click())
	check(game.rival != before and game.rival != game.player, "clicking the rival doesn't change them")
	var expected: Array = [game.fighters[game.player].display_name, game.fighters[game.rival].display_name]
	select._fight.gui_input.emit(_click())
	check(game.screen == game.Screen.FIGHT and not select.visible, "clicking FIGHT doesn't start")
	for i in 2:
		check(game.sim.fighters[i].data.display_name == expected[i], "the wrong fighter walked in")


## The pause screen tells the truth: every move and combo on it is played, and its buttons do what they say.
func _pause_menu() -> void:
	var menu: PauseMenu = game._hud.paused
	var slots: Array[StringName] = [&"light", &"heavy", &"low", &"rising", &"air", &"throw", &"special", &"special_forward", &"special_down", &"ultimate"]
	for who in 2:
		var id: StringName = game.fighters[who].id
		var rows: Array = PauseMenu.MOVES[id][0] + PauseMenu.MOVES[id][1]
		var has: Array = slots.filter(func(slot: StringName) -> bool: return game.fighters[who].attacks.has(slot))
		for i in rows.size():
			fight(900, who == 1)
			game.sim.fighters[0].meter = game.sim.fighters[0].data.attacks[&"ultimate"].cost
			var steps := _steps(rows[i][1])
			var seen := _perform(steps)
			if i < has.size():
				check(seen.moves == [has[i]], "%s does %s, not %s" % [rows[i][0], seen.moves, has[i]])
			else:
				check(seen.moves.size() == steps.size() and not seen.escaped, "%s: %s breaks off after %s" % [id, rows[i][0], seen.moves])
	fight()
	game._pause()
	check(menu.visible and menu._pages[menu.tab].visible, "the pause screen doesn't open")
	for i in 3:
		menu._tabs[i].gui_input.emit(_click())
		check(menu.tab == i and menu._pages.filter(func(p: Control) -> bool: return p.visible).size() == 1, "tab %d doesn't open" % i)
	game._menu_pressed(KEY_RIGHT)
	check(menu.tab == 0, "the tabs don't go round")
	var button := InputEventJoypadButton.new()
	button.pressed = true
	for press: Array in [[JOY_BUTTON_START, KEY_ENTER], [JOY_BUTTON_Y, KEY_R], [JOY_BUTTON_BACK, KEY_Q]]:
		button.button_index = press[0]
		check(game._menu_key(button) == press[1], "gamepad button %d does the wrong thing while paused" % press[0])
	game._menu_pressed(KEY_ENTER)
	check(game.screen == game.Screen.FIGHT and not menu.visible, "the fight doesn't resume")
	game._pause()
	game._menu_pressed(KEY_Q)
	check(game.screen == game.Screen.TITLE and not menu.visible and game._hud.select.visible, "quitting doesn't lead to the first screen")


## What to hold for each press of a row: keys joined by + go down together, "Jump," goes first.
func _steps(what: String) -> Array[int]:
	var steps: Array[int] = []
	var joined := false
	for part in MenuScreen._parts(what):
		if part == "+":
			joined = true
			continue
		var words := {"Jump,": F.UP, "Toward +": F.RIGHT}
		var bits: int = words[part] if words.has(part) else PlayerInput.KEYS[OS.find_keycode_from_string(part.substr(1, part.length() - 2))]
		if joined:
			steps[-1] |= bits
		else:
			steps.append(bits)
		joined = part.ends_with("+")
	return steps


## Presses each step as the one before it connects, and reports the moves that came out.
func _perform(steps: Array[int]) -> Dictionary:
	var me: FighterState = game.sim.fighters[0]
	var foe: FighterState = game.sim.fighters[1]
	var seen := {moves = [], escaped = false}
	var next := 0
	for t in 240:
		var bits := 0
		if next < steps.size() and (next == 0 or steps[next - 1] == F.UP and me.pos.y > 300 or me.contact and seen.moves.size() == next):
			bits = steps[next]
			next += 1
		game.sim.step(bits, 0)
		for event: Dictionary in game.sim.events:
			if event.type == &"attack" and event.who == 0:
				seen.moves.append(event.id)
		if seen.moves.size() in range(1, steps.size()) and me.contact and foe.state == F.S.IDLE:
			seen.escaped = true
	return seen


## The line of keys fits between the power bars, and glows only when the match is over.
func _key_line() -> void:
	fight()
	var hints: KeyHints = game._hud.hints
	for i in game.DUMMY.size():
		game._menu_pressed(KEY_T)
		check(hints._strip.size.x < 400, "the keys run into the power bars (%s, %.0f wide)" % [game.DUMMY[game.dummy], hints._strip.size.x])
	game._start(false)
	check(hints._strip != null and not hints.glowing, "the keys glow during the fight")
	for winner in 2:
		game._on_event({type = &"match_end", who = winner})
		check(hints.glowing, "the keys don't glow after the match")
		game._start(true)
		check(not hints.glowing, "the keys still glow in the rematch")


## Close together: one fighter stays in front until the other attacks, and a barrage doesn't flicker.
func _calm_up_close() -> void:
	for as_dev: bool in [true, false]:
		fight(620, as_dev)
		var front := -1
		for t in 150:
			play(1, F.LIGHT if t == 40 else (F.RIGHT if t < 30 else 0))
			var now := 0 if figure(0).sorting_offset > figure(1).sorting_offset else 1
			check(figure(0).sorting_offset != figure(1).sorting_offset, "nobody is in front at frame %d" % t)
			check(now == front or front < 0 or t in range(40, 46), "the fighters swap places at frame %d" % t)
			front = now
		check(front == 0, "the attacker falls behind again after the attack")
	fight(700, false)
	game.sim._start_attack(0, &"special_forward")
	var glows := 0
	var before := 0.0
	var lifted := 0
	for t in 90:
		play(1)
		var morgan: MorganFigure = figure(0)
		if morgan._ghost_life > before and morgan._ghost_life > 0.1:
			glows += 1
		before = morgan._ghost_life
		if morgan._picture == &"special_forward_wind" and game.sim.fighters[0].attack and game.sim.fighters[0].is_active():
			lifted += 1
	check(glows == 1, "the barrage glows %d times" % glows)
	check(lifted >= 12, "the clipboard only twitches between stamps")


func _click() -> InputEventMouseButton:
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	return click


## Any window from 16:9 to 21:9 is filled: no bars, no edge of the painting, and the HUD in the middle.
func _fills_the_window() -> void:
	var before := root.size
	var stage: StageView = game._stage
	for window: Vector2i in [Vector2i(1280, 720), Vector2i(1920, 937), Vector2i(1728, 720)]:
		root.size = window
		play(1)
		var shown := root.get_visible_rect().size
		check(absf(shown.aspect() - float(window.x) / window.y) < 0.01, "bars beside the game at %s" % window)
		check(is_equal_approx(game._hud.offset.x, (shown.x - 1280) / 2), "the HUD is off centre at %s" % window)
		for cover: Control in [game._hud._white, game._hud._slide, game._hud.paused._back]:
			check(is_equal_approx(cover.size.x, shown.x) and is_equal_approx(cover.position.x, -game._hud.offset.x), "a full-screen picture has edges at %s" % window)
		for at: Array in [[-6000, -5000], [5000, 6000], [-3500, 3500]]:
			fight(1000)
			game.sim.fighters[0].pos.x = at[0]
			game.sim.fighters[1].pos.x = at[1]
			play(90)
			var half := tan(deg_to_rad(20)) * shown.aspect()
			var wall: MeshInstance3D = stage._office._wall
			var spare := CornerOffice.WIDTH / 2 - absf(stage._look.x - wall.position.x) - half * (stage._distance + CornerOffice.DEPTH)
			check(spare > 0, "the arena ends %.2f m too early at %s" % [-spare, window])
			for i in 2:
				check(absf(at[i] / 1000.0 - stage._look.x) < half * stage._distance, "a fighter is off screen at %s" % window)
	root.size = before
	play(1)
