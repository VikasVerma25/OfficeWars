extends Node3D
## Title, pause and match flow: feeds player and CPU input to CombatSim and passes its events to the views.

const ULTIMATE_SPEED := 0.75  ## of normal, so that there is time to enjoy it
const F = preload("res://scripts/combat/fighter_state.gd")
const PM := "res://data/characters/project_manager.tres"
const DEV := "res://data/characters/developer.tres"
## Everyone who can be picked, in the order of their cards. `other` is the second colour scheme, under its own name.
const ROSTER: Array[Dictionary] = [{data = PM}, {data = DEV}, {data = DEV, other = "NIGHT-SHIFT DEVIN"}]
const DUMMY: Array[String] = ["STANDS", "GUARDS HIGH", "GUARDS LOW", "ATTACKS"]
const QUARTERS: Array[StringName] = [&"quarter_1", &"quarter_2", &"final_quarter"]

const CONTROLS := """MOVE   A D or arrows          JUMP   W          CROUCH   S
GUARD   hold away from your opponent, add S against low attacks
DASH   double-tap a direction, or Shift
LIGHT   J or Z          HEAVY   K or X          SPECIAL   L or C          THROW   J+K
ULTIMATE   U or V, when all three POWER bars are full. Hitting, blocking and getting hit fill them.
Combo: light, light, heavy, special or ultimate.     S + heavy launches.     Throws beat guarding.
MORGAN   toward + special: clipboard barrage          S + special: three meeting invites
GAMEPAD   X light   Y heavy   B special   A jump   RB dash   LB throw   RT ultimate"""

## What the last blow of each ultimate announces.
const ENDINGS := {&"developer": "DEPLOYED TO PRODUCTION", &"project_manager": "MEETS NO EXPECTATIONS"}

enum Screen { TITLE, FIGHT, PAUSED }

var sim: CombatSim
var screen := Screen.TITLE
var training := false
var fighters: Array[CharacterData] = []  ## ROSTER, loaded
var player := 1  ## places in the roster; never the same. The game opens with Devin
var rival := 0
var level := 1
var dummy := 0

var _controls := PlayerInput.new()
var _cpu: CpuPlayer
var _views: Array[FighterView] = []
var _stage := StageView.new()
var _hud := Hud.new()
var _wide := 0  ## of the picture, 720 high
var _due := 0.0  ## part of the next simulation step that has already passed
var _clocked_in := not OS.has_feature("web")  ## browsers stay silent until the first key or click


## The picture is as wide as the window: more of the arena at the sides, never stretched. Beyond 21:9 the painting ends.
## Asked every frame: the size_changed signal misses the last step when a browser window is resized.
func _fit_window() -> void:
	var window := get_window()
	var wide := clampi(roundi(720.0 * window.size.x / maxi(window.size.y, 1)), 1280, 1728)
	if wide != _wide:
		_wide = wide
		window.content_scale_size = Vector2i(wide, 720)
		_hud.fit(wide)


func _ready() -> void:
	add_child(_stage)
	add_child(_hud)
	_fit_window()
	_load_roster()
	_hud.select.open_cards(fighters.size())
	_hud.select.pressed.connect(_clicked)
	if OS.has_feature("web") and str(JavaScriptBridge.eval("location.search")).contains("selftest"):
		print("SELFTEST ", ReplayCheck.fingerprint())
	_new_match()
	_stage.warm_up()
	_show_title()


func _new_match() -> void:
	for v in _views:
		v.queue_free()
	_views.clear()
	sim = CombatSim.new(fighters[player], fighters[rival])
	_cpu = CpuPlayer.new(1, level, randi())
	for f in sim.fighters:
		var v := FighterView.new()
		add_child(v)
		v.setup(f)
		_views.append(v)


func _load_roster() -> void:
	for entry in ROSTER:
		var fighter: CharacterData = load(entry.data)
		if entry.has("other"):
			fighter = fighter.duplicate()
			fighter.display_name = entry.other
			fighter.alternate = true
		fighters.append(fighter)


func _pick(who: int) -> void:
	player = posmod(who, fighters.size())
	if rival == player:
		_next_rival()


func _next_rival() -> void:
	rival = (rival + 1) % fighters.size()
	if rival == player:
		_next_rival()


func _show_title() -> void:
	screen = Screen.TITLE
	_hud.title(fighters, player, rival, CpuPlayer.LEVELS[level].name, not _clocked_in)
	if _clocked_in:
		_stage.music(&"title")


func _start(as_training: bool) -> void:
	training = as_training
	screen = Screen.FIGHT
	_controls.release_all()
	_new_match()
	_hud.close()
	_stage.music(&"arena")
	_show_hint()
	_on_event({type = &"round_start", who = -1})


func _pause() -> void:
	screen = Screen.PAUSED
	_stage.pause_music(true)
	_controls.release_all()
	_hud.pause("%s\n\nEnter  resume          R  restart          Q  quit to title" % CONTROLS)


func _show_hint() -> void:
	_hud.hint("P pause   M mute   T dummy: %s   F2 hitboxes" % DUMMY[dummy] if training else "P pause and controls    M mute")


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT and screen == Screen.FIGHT:
		_pause()


func _unhandled_input(event: InputEvent) -> void:
	if not _clocked_in:
		if event.is_pressed():
			_clocked_in = true
			_show_title()
		return
	if screen == Screen.FIGHT:
		_controls.handle(event)
	_menu_pressed(_menu_key(event))


func _clicked(key: Key) -> void:
	if _clocked_in:
		_menu_pressed(key)
	else:
		_clocked_in = true
		_show_title()


func _menu_pressed(key: Key) -> void:
	if key == KEY_NONE:
		return
	if key == KEY_M:
		AudioServer.set_bus_mute(0, not AudioServer.is_bus_mute(0))
	match screen:
		Screen.TITLE:
			_title_key(key)
		Screen.PAUSED:
			if key in [KEY_ENTER, KEY_P, KEY_ESCAPE]:
				screen = Screen.FIGHT
				_stage.pause_music(false)
				_hud.close()
			elif key == KEY_R:
				_start(training)
			elif key == KEY_Q:
				_show_title()
		Screen.FIGHT:
			if key in [KEY_P, KEY_ESCAPE, KEY_H]:
				_pause()
			elif key == KEY_F2:
				_stage.show_boxes = not _stage.show_boxes
			elif key == KEY_T and training:
				dummy = (dummy + 1) % DUMMY.size()
				_show_hint()
			elif key == KEY_ENTER and sim.phase == CombatSim.Phase.MATCH_END:
				_start(training)


## The key pressed by this event, with gamepad buttons mapped to their menu equivalents.
func _menu_key(event: InputEvent) -> Key:
	if event is InputEventKey and event.pressed and not event.echo:
		return KEY_ENTER if event.physical_keycode == KEY_KP_ENTER else event.physical_keycode
	if event is InputEventJoypadButton and event.pressed:
		if event.button_index == JOY_BUTTON_START:
			return KEY_P if screen == Screen.FIGHT and sim.phase != CombatSim.Phase.MATCH_END else KEY_ENTER
		if screen == Screen.TITLE and event.button_index == JOY_BUTTON_Y:
			return KEY_R
		if screen != Screen.FIGHT:
			return {JOY_BUTTON_A: KEY_ENTER, JOY_BUTTON_DPAD_LEFT: KEY_LEFT, JOY_BUTTON_DPAD_RIGHT: KEY_RIGHT,
				JOY_BUTTON_DPAD_UP: KEY_UP, JOY_BUTTON_DPAD_DOWN: KEY_DOWN}.get(event.button_index, KEY_NONE)
	return KEY_NONE


func _title_key(key: Key) -> void:
	match key:
		KEY_LEFT, KEY_A:
			_pick(player - 1)
		KEY_RIGHT, KEY_D:
			_pick(player + 1)
		KEY_UP, KEY_W:
			level = mini(level + 1, CpuPlayer.LEVELS.size() - 1)
		KEY_DOWN, KEY_S:
			level = maxi(level - 1, 0)
		KEY_R:
			_next_rival()
		KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6, KEY_7:
			if key - KEY_1 >= fighters.size():
				return
			_pick(key - KEY_1)
		KEY_ENTER, KEY_SPACE:
			_start(false)
			return
		KEY_T:
			_start(true)
			return
		_:
			return
	_stage.play(&"tick")
	_show_title()


func _physics_process(_delta: float) -> void:
	if screen != Screen.FIGHT:
		return
	# Slow motion runs fewer simulation steps, so the rules never notice.
	var speed := _speed()
	_due = _due + speed if speed < 1.0 else 1.0
	if _due < 1.0:
		return
	_due -= 1.0
	var opponent := _dummy_bits() if training else _cpu.think(sim)
	sim.step(_controls.read(), opponent)
	if training:
		for f in sim.fighters:
			f.meter = F.METER_MAX  # always ready to practise with
	for v in _views:
		v.after_step()
	for e in sim.events:
		_on_event(e)
	if sim.cinematic_by >= 0 and sim.fighters[sim.cinematic_by].data.id == &"developer":
		match sim.cinematic_frame:
			ProductionDeployment.STALL:  # everything stops, even the music
				_stage.play(&"ult_stuck")
				_stage.pause_music(true)
			ProductionDeployment.PUNCH:
				_stage.play(&"hit_heavy", 0.8)
				_stage.play(&"ult_start", 1.3)
				_stage.shake(0.35)
				_stage.pause_music(false)
	if sim.cinematic_by >= 0 and sim.fighters[sim.cinematic_by].data.id == &"project_manager":
		var t := sim.cinematic_frame
		if t >= QuarterlyReview.QUESTIONS and t < QuarterlyReview.SKY and (QuarterlyReview.SKY - 4 - t) % QuarterlyReview.TICK == 0:
			_stage.play(&"tick", remap(t, QuarterlyReview.QUESTIONS, QuarterlyReview.SKY, 0.9, 1.4))
		elif t == QuarterlyReview.SKY:
			_stage.play(&"ult_start", 0.8)
	for f in sim.fighters:
		if f.status and f.status_left <= 180 and f.status_left % 30 == 0 and sim.hitstop == 0 and sim.cinematic_by < 0:
			_stage.play(&"tick", 1.0 + (180 - f.status_left) / 300.0)


func _speed() -> float:
	if sim.phase == CombatSim.Phase.ROUND_END and sim.phase_timer > CombatSim.ROUND_END_FRAMES - 25:
		return 1.0 / 3.0
	# Only while nobody can act: the attack still travels at full speed, so it is as hard to avoid as ever.
	if sim.cinematic_by >= 0 or (sim.ultimate_by() >= 0 and sim.hitstop > 0):
		return ULTIMATE_SPEED
	return 1.0


func _process(delta: float) -> void:
	_fit_window()
	if screen == Screen.PAUSED:
		return
	var alpha := _due + _speed() * Engine.get_physics_interpolation_fraction()
	for v in _views:
		v.introducing = screen == Screen.FIGHT and sim.phase == CombatSim.Phase.INTRO and sim.phase_timer > 25
		v.act = _stage.act(sim, _views.find(v))
		var star := sim.ultimate_by()
		# Whoever is unleashing an ultimate keeps moving while the fight holds still.
		v.draw(delta, alpha, sim.hitstop > 0 and not (star >= 0 and v.fighter == sim.fighters[star]))
	_stage.draw(delta, _views, sim, alpha)
	_hud.draw(delta, sim)


func _dummy_bits() -> int:
	var me := sim.fighters[1]
	match dummy:
		1: return me.back_bit() if sim.threatened[1] else 0
		2: return F.DOWN | (me.back_bit() if sim.threatened[1] else 0)
		3:
			if absi(sim.fighters[0].pos.x - me.pos.x) > 1100:
				return F.LEFT if sim.fighters[0].pos.x < me.pos.x else F.RIGHT
			return F.LIGHT if sim.clock % 50 == 0 else 0
	return 0


func _on_event(e: Dictionary) -> void:
	var i: int = e.who
	_stage.react(e, sim)
	match e.type:
		&"round_start":
			for v in _views:
				v.victory = false
				v.snap()
			var quarter := QUARTERS[mini(sim.fighters[0].wins + sim.fighters[1].wins, 2)]
			_hud.announce("", 1.5, Color.WHITE, [quarter])
			_stage.play(&"round")
			_stage.play("announcer/" + quarter)
		&"fight":
			_hud.announce("GET TO WORK!", 0.8, Color(1, 0.85, 0.3), [&"fight"])
			_stage.play(&"announcer/fight")
		&"attack" when e.id == &"ultimate":
			_stage.play(&"ult_start")
		&"ultimate_hit":
			_stage.play(&"ult_beam")
		&"ultimate_beat":
			_views[i].flash()
			_stage.play(&"ult_beam", randf_range(0.95, 1.1))
			_stage.shake(0.2)
		&"ultimate_end":
			_hud.whiteout()
			_stage.play(&"ult_end")
			_stage.shake(0.6)
			_hud.announce(ENDINGS[sim.fighters[i].data.id], 1.3, Hud.energy(sim.fighters[i]))
		&"meter_full":
			_stage.play(&"meter_full")
			_hud.ultimate_ready(i)
		&"attack", &"jump", &"dash":
			_stage.play(&"whoosh", randf_range(0.9, 1.2))
		&"land":
			pass
		&"hit":
			_views[i].flash()
			_hud.combo(1 - i, e.combo)
			_stage.play(&"hit_heavy" if e.heavy else &"hit_light", randf_range(0.93, 1.07))
			var unleashed := sim.fighters[1 - i].attack and sim.fighters[1 - i].attack.id == &"ultimate"
			_stage.spark(e.pos, -sim.fighters[i].facing, Hud.energy(sim.fighters[1 - i]) if unleashed else Color(1, 0.75, 0.25),
					1.6 if e.heavy else 1.0, sim.fighters[1 - i].data.id)
			_stage.shake(0.32 if e.heavy else 0.16)
		&"block":
			_stage.play(&"block", randf_range(0.95, 1.05))
			_stage.spark(e.pos, -sim.fighters[i].facing, Color(0.5, 0.8, 1), 0.8)
		&"grab":
			_stage.play(&"grab")
		&"throw_break":
			_stage.play(&"block", 0.8)
			_hud.announce("MEETING DECLINED", 0.7)
		&"spawn":
			_stage.play(&"place")
		&"status_applied":
			_stage.play(&"attach")
		&"status_hurried":
			_stage.play(&"tick", 1.5)
		&"status_cleared":
			_stage.play(&"cleared")
			_hud.announce("DELIVERED ON TIME", 0.8, Color(0.5, 1, 0.6))
		&"status_expired":
			_stage.play(&"explode")
			_stage.shake(0.45)
			_stage.spark(sim.fighters[i].pos + Vector2i(0, 1200), 1, Color(1, 0.2, 0.1), 2.2)
			_hud.announce("DEADLINE MISSED", 1.0, Color(1, 0.25, 0.2))
		&"round_end":
			_stage.play(&"ko")
			if i < 0:
				_hud.announce("LET'S TAKE THIS OFFLINE", 3.0, Color.WHITE, [&"draw"])
			else:
				_views[i].victory = true
				var flawless := sim.fighters[i].health == sim.fighters[i].data.health
				var verdict := &"perfect" if flawless else (&"ko" if e.ko else &"time_up")
				_hud.announce("OFFBOARDED" if e.ko else "END OF BUSINESS DAY", 3.0, Color(1, 0.85, 0.3), [verdict])
				_stage.play("announcer/" + verdict)
		&"match_end":
			if i == 0:
				_hud.announce("", 9999.0, Color.WHITE, [&"you_win", &"exceeds_expectations"])
				_stage.music(&"victory")
				_stage.play(&"announcer/you_win")
			else:
				_hud.announce("", 9999.0, Color.WHITE, [&"you_lose", &"needs_improvement"])
				_stage.music(&"defeat")
				_stage.play(&"announcer/you_lose")
			_hud.hint("Enter rematch    P pause or quit")
		_:
			push_error("No reaction to event '%s'" % e.type)
