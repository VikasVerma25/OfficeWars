class_name Hud extends CanvasLayer
## Everything drawn over the fight. Laid out for player 1 in a fixed 1280 x 720 screen and mirrored for player 2.
## A wider screen keeps that layout in the middle; only what covers everything reaches the edges: see fit().
## Frames are coloured by side, not by character, so a new fighter only needs portraits.

const WIDTH := 1280.0
const HEIGHT := 720.0
const FULL := 351.0  ## length of a full health bar
const LOW := 0.25  ## share of health at which the bar turns red
const CELL := 92.0  ## length of a full power bar
const DISPLAY := preload("res://assets/fonts/BarlowCondensed-ExtraBoldItalic.ttf")
const BODY := preload("res://assets/fonts/BarlowCondensed-SemiBold.ttf")

const PACK := "res://assets/art/OfficeWars_HUD_Asset_Pack/sprites/"
const PORTRAIT: Array[Texture2D] = [preload(PACK + "portrait/portrait_nameplate_p1.png"), preload(PACK + "portrait/portrait_nameplate_p2.png")]
const HEALTH: Array[Texture2D] = [preload(PACK + "health/health_frame_p1.png"), preload(PACK + "health/health_frame_p2.png")]
const HEALTH_FILL: Array[Texture2D] = [preload(PACK + "health/health_fill_p1.png"), preload(PACK + "health/health_fill_p2.png")]
const HEALTH_LOW := preload(PACK + "health/health_fill_critical.png")
const HEALTH_LOST := preload(PACK + "health/health_fill_damage_trail.png")
const POWER: Array[Texture2D] = [preload(PACK + "power/power_p1_0.png"), preload(PACK + "power/power_p2_0.png")]
const POWER_FULL: Array[Texture2D] = [preload(PACK + "power/power_p1_3.png"), preload(PACK + "power/power_p2_3.png")]
const POWER_CELL: Array[Texture2D] = [preload(PACK + "power/power_p1_1.png"), preload(PACK + "power/power_p2_1.png")]
const QUARTER_WON: Array[Texture2D] = [preload(PACK + "quarters/quarter_won_p1.png"), preload(PACK + "quarters/quarter_won_p2.png")]
const QUARTER_EMPTY := preload(PACK + "quarters/quarter_empty.png")
const QUARTER_LABEL := preload(PACK + "quarters/quarter_label.png")
const TIMER := preload(PACK + "timer/timer_normal.png")
const TIMER_URGENT := preload(PACK + "timer/timer_urgent.png")
const ULTIMATE := preload(PACK + "ultimate/ultimate_charging.png")
const ULTIMATE_READY := preload(PACK + "ultimate/ultimate_ready.png")
const BADGE_GUARD := preload(PACK + "status/status_guard.png")
const BADGE_LOW := preload(PACK + "status/status_critical.png")
const COMBO := preload(PACK + "callouts/combo.png")
const DEPLOY := "res://assets/characters/developer/deployment/"
const BAR_FRAME := preload(DEPLOY + "bar_frame.png")
const BAR_FILL := preload(DEPLOY + "bar_fill.png")
const BAR_BROKEN := preload(DEPLOY + "bar_broken.png")
const REVIEW := "res://assets/characters/project_manager/review/"
const REVIEW_BAR := preload(REVIEW + "bar_frame.png")
const REVIEW_FILL := preload(REVIEW + "bar_fill.png")
const REVIEW_FULL := preload(REVIEW + "bar_full.png")
const BAR_WIDTH := 633.6
const CUTIN := """
uniform vec3 rim : source_color = vec3(1.0);
void fragment() {
	float slant = (UV.x - 0.5) * 0.12;
	float edge = min(UV.y - 0.07 - slant, 0.93 - slant - UV.y);
	COLOR.rgb = mix(recolour(rim), recolour(COLOR.rgb), step(0.018, edge));
	COLOR.a *= step(0.0, edge);
}
"""
const READY := preload(PACK + "callouts/ultimate_ready_text.png")
## Pictures announce() can show.
const CALLOUTS := {
	&"quarter_1": preload(PACK + "callouts/quarter_1.png"),
	&"quarter_2": preload(PACK + "callouts/quarter_2.png"),
	&"final_quarter": preload(PACK + "callouts/final_quarter.png"),
	&"fight": preload(PACK + "callouts/fight.png"),
	&"ko": preload(PACK + "callouts/ko.png"),
	&"time_up": preload(PACK + "callouts/time_up.png"),
	&"perfect": preload(PACK + "results/perfect.png"),
	&"draw": preload(PACK + "results/draw.png"),
	&"you_win": preload(PACK + "results/you_win.png"),
	&"you_lose": preload(PACK + "results/you_lose.png"),
	&"exceeds_expectations": preload(PACK + "results/exceeds_expectations.png"),
	&"needs_improvement": preload(PACK + "results/needs_improvement.png"),
}

var _bars: Array[ColorRect] = []
var _ghosts: Array[ColorRect] = []
var _names: Array[Label] = []
var _portraits: Array[TextureRect] = []
var _wins: Array[Array] = [[], []]  ## one diamond for each quarter needed
var _badges: Array[TextureRect] = []
var _combos: Array[Label] = []
var _combo_time := [0.0, 0.0]
var _ready_art: Array[TextureRect] = []
var _ready_time := [0.0, 0.0]
var _timer: TextureRect
var _clock: Label
var _quarter: Label
var _powers: Array[Array] = [[], []]  ## three bar fills for each fighter
var _power_frames: Array[TextureRect] = []
var _orbs: Array[TextureRect] = []
var _power_labels: Array[Label] = []
var _white: ColorRect
var _scene: Control  ## title and progress of an ultimate
var _scene_title: Label
var _scene_text: Label
var _slide: TextureRect  ## frames the screen while Morgan presents
var _deploy_bar: TextureRect  ## progress of an ultimate, in its owner's style
var _deploy_fill: ColorRect
var _cutin: TextureRect  ## close-up that crosses the screen as an ultimate begins
var _cutins := {}
var _shaders := {}
var _power_row := Control.new()
var _time := 0.0
var _warming := 10
var _shout: VBoxContainer  ## pictures with a caption, or big text alone
var _shout_art: Array[TextureRect] = []
var _big: Label
var _big_time := 0.0
var _hint: Label
var _panel: Control
var _art: Control
var _menu: Label
var _picks: Array[Label] = []
var _panel_text: Label
var _panel_back: ColorRect
var _art_back: TextureRect
var _wide := WIDTH  ## of the whole screen


func fit(wide: float) -> void:
	_wide = wide
	var margin := (wide - WIDTH) / 2
	offset.x = margin
	for cover: Control in [_white, _slide, _panel_back, _art_back]:
		cover.position.x = -margin
		cover.size = Vector2(wide, HEIGHT)


func _ready() -> void:
	for i in 2:
		_sprite(HEALTH[i], i, Vector2(109, -21), 0.52)
		_ghosts.append(_fill_rect(i, Rect2(187.5, 34, FULL, 35.5), _crop(HEALTH_LOST, Rect2(36, 47, 815, 74)), i == 0))
		_bars.append(_fill_rect(i, Rect2(187.5, 34, FULL, 35.5), _crop(HEALTH_FILL[i], Rect2(38, 44, 813, 71)), i == 0))
		for bar: ColorRect in [_ghosts[i], _bars[i]]:
			bar.get_child(0).flip_h = i == 1
		var face := _sprite(null, i, Vector2(36, 50), 1.0, Vector2(120, 100))
		face.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		face.material = _recoloured()
		_portraits.append(face)
		_sprite(PORTRAIT[i], i, Vector2(-46, 16), 0.55)
		_names.append(_text(i, Vector2(186, 93), 200, 25))
		for n in CombatSim.WINS_NEEDED:
			_wins[i].append(_sprite(QUARTER_EMPTY, i, Vector2(176 + n * 40, 129), 1.0, Vector2(56, 56)))
		_badges.append(_sprite(BADGE_GUARD, i, Vector2(4, 118), 1.0, Vector2(72, 72)))
		_combos.append(_text(i, Vector2(30, 196), 240, 48))
		var combo_art := _sprite(COMBO, i, Vector2(20, 246), 0.25)
		combo_art.reparent(_combos[i])
	_timer = _sprite(TIMER, 0, Vector2(549, -48), 0.5)
	_clock = _text(0, Vector2(540, 32), 200, 30)
	_clock.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_sprite(QUARTER_LABEL, 0, Vector2(588, 53), 0.28)
	_quarter = _text(0, Vector2(590, 94), 100, 23)
	_quarter.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_shout = VBoxContainer.new()
	add_child(_shout)
	_shout.position = Vector2(0, 130)
	_shout.size = Vector2(WIDTH, 200)
	_shout.pivot_offset = _shout.size / 2
	_shout.alignment = BoxContainer.ALIGNMENT_CENTER
	_shout.add_theme_constant_override(&"separation", -6)
	for height: float in [170.0, 120.0]:
		var art := _sprite(null, 0, Vector2.ZERO, 1.0, Vector2.ZERO)
		art.custom_minimum_size.y = height
		art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		art.reparent(_shout)
		_shout_art.append(art)
	_big = _label(84)
	_big.reparent(_shout)
	_big.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint = _label(19, BODY)
	_hint.position.y = HEIGHT - 34
	_hint.size.x = WIDTH
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_build_power()
	_build_scene()
	_build_title()
	_panel = _screen()
	_panel_back = ColorRect.new()
	_panel_back.color = Color(0.04, 0.04, 0.09, 0.86)
	_panel.add_child(_panel_back)
	var heading := _label(72)
	heading.reparent(_panel)
	heading.text = "ON MUTE"
	heading.position = Vector2(0, 70)
	heading.size.x = WIDTH
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.modulate = Color(1, 0.86, 0.35)
	_panel_text = _label(27, BODY)
	_panel_text.reparent(_panel)
	_panel_text.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_panel_text.offset_top = 90
	_panel_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_panel_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER


func _build_power() -> void:
	for i in 2:
		_power_frames.append(_sprite(POWER[i], i, Vector2(52, 620), 0.46))
		# One lit cell cut from the artwork serves all three bars.
		var cell := _crop(POWER_CELL[i], Rect2(190, 82, 200, 80) if i == 0 else Rect2(498, 82, 200, 80))
		for n in FighterState.METER_MAX / FighterState.BAR:
			_powers[i].append(_fill_rect(i, Rect2(139.4 + n * 91, 657.7, CELL, 36.8), cell, i == 1))
		_orbs.append(_sprite(ULTIMATE, i, Vector2(-4, 622), 1.0, Vector2(96, 96)))
		_power_labels.append(_text(i, Vector2(88, 612), 300, 23))
		_ready_art.append(_sprite(READY, i, Vector2(14, 520), 0.32))
	add_child(_power_row)
	for node: Control in _power_frames + _powers[0] + _powers[1] + _orbs + _power_labels + _ready_art:
		node.reparent(_power_row)


func _build_scene() -> void:
	_white = ColorRect.new()
	_white.color = Color(1, 1, 1, 0)
	_white.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_white)
	_scene = _screen()
	_slide = TextureRect.new()
	_slide.texture = preload(REVIEW + "slide_frame.png")
	_slide.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_scene.add_child(_slide)
	_cutin = TextureRect.new()
	_cutin.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_cutin.material = _recoloured(CUTIN)
	_scene.add_child(_cutin)
	_deploy_bar = _sprite(BAR_FRAME, 0, Vector2(294, 632), 0.75)
	_deploy_bar.reparent(_scene)
	_deploy_fill = _fill_rect(0, Rect2(323, 653.6, BAR_WIDTH, 43.2), BAR_FILL, false)
	_deploy_fill.reparent(_scene)
	_deploy_bar.material = _recoloured()
	_deploy_fill.get_child(0).material = _recoloured()
	_scene_title = _label(54)
	_scene_title.autowrap_mode = TextServer.AUTOWRAP_WORD
	_scene_title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_scene_text = _label(26)
	for row: Array in [[_scene_title, 136.0, 70.0], [_scene_text, 656.0, 36.0]]:
		var l: Label = row[0]
		l.reparent(_scene)
		l.set_anchors_preset(Control.PRESET_TOP_WIDE)
		l.offset_left = 0
		l.offset_right = 0
		l.offset_top = row[1]
		l.offset_bottom = row[1] + row[2]
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_scene_title.set_anchors_preset(Control.PRESET_TOP_LEFT)  # it moves beside the close-up


func whiteout() -> void:
	_white.color.a = 0.55


## Main colour of a fighter's energy.
static func energy(f: FighterState) -> Color:
	if f.data.id == &"developer":
		return Color(1, 0.42, 0.15) if f.data.alternate else Color(0.1, 0.95, 0.82)
	return Color(1, 0.8, 0.25)


func _draw_power(sim: CombatSim) -> void:
	for i in 2:
		var f := sim.fighters[i]
		var full := f.meter >= FighterState.METER_MAX
		var glow := 0.5 + 0.5 * sin(_time * 7.0)
		for n in _powers[i].size():
			var fill: ColorRect = _powers[i][n]
			var part := clampf(float(f.meter - n * FighterState.BAR) / FighterState.BAR, 0, 1)
			if i == 0:
				fill.offset_right = fill.offset_left + CELL * part
			else:
				fill.offset_left = fill.offset_right - CELL * part
			fill.visible = not full  # the full frame has its own lit cells
			fill.modulate = Color.WHITE if part == 1.0 else Color(0.6, 0.6, 0.65)
		_power_frames[i].texture = POWER_FULL[i] if full else POWER[i]
		_orbs[i].texture = ULTIMATE_READY if full else ULTIMATE
		_orbs[i].modulate = Color.WHITE.lerp(Color(1.3, 1.3, 1.3), glow) if full else Color(0.65, 0.65, 0.7)
		_power_labels[i].text = ("U  ULTIMATE READY" if i == 0 else "ULTIMATE READY") if full else "POWER"
		_power_labels[i].modulate = energy(f).lerp(Color.WHITE, glow) if full else Color(0.85, 0.85, 0.9)


func _draw_scene(sim: CombatSim) -> void:
	if _warming > 0:
		# Draw every title once, too faint to see: preparing big letters mid-fight causes a hitch.
		_warming -= 1
		_scene_title.text = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
		_scene.modulate.a = 0.01
		_cutin.texture = _cutin_art(sim.fighters[_warming % 2].data.id)
		# Text alone is big, a caption is small: warm up both sizes.
		var art: Array[StringName] = []
		if _warming % 2:
			art.append(&"fight")
		announce(_scene_title.text if _warming > 0 else "", 0.1, Color(1, 1, 1, 0.01), art)
		return
	var by := sim.ultimate_by()
	_power_row.modulate.a = 0.0 if _scene.visible else 1.0
	_hint.modulate.a = _power_row.modulate.a
	_scene.modulate.a = 1.0
	_scene.visible = by >= 0 and (sim.cinematic_by == by or sim.fighters[by].frame < sim.fighters[by].attack.startup)
	if not _scene.visible:
		return
	var f := sim.fighters[by]
	var t := sim.cinematic_frame if sim.cinematic_by == by else 0
	var done := 0
	for beat in f.attack.beats:
		done += int(t >= beat.x)
	var part := float(done) / f.attack.beats.size()
	_scene_title.text = f.attack.title
	_scene_title.modulate = energy(f)
	_scene_title.visible = t < 60  # then the picture has the screen
	_slide.visible = t > 0 and f.data.id == &"project_manager"
	_deploy_bar.visible = t > 0
	_deploy_fill.visible = _deploy_bar.visible
	_draw_cutin(sim, by, f)
	match f.data.id:
		&"developer":
			# The joke: everything waits at 99%.
			var forced := t >= ProductionDeployment.PUNCH
			part = 1.0 if forced else minf(float(t) / ProductionDeployment.STALL, 0.99)
			_scene_text.text = "Deploying on a Friday..." if t == 0 else "Deploying to production  %d%%" % int(part * 100)
			if t > ProductionDeployment.STALL + 20 and not forced:
				_scene_text.text += "  ..."
			_deploy_bar.texture = BAR_BROKEN if forced else BAR_FRAME
			_deploy_fill.get_child(0).texture = BAR_FILL
		&"project_manager":
			var falling := t >= QuarterlyReview.FALL
			_deploy_bar.texture = REVIEW_FULL if falling else REVIEW_BAR
			_deploy_fill.get_child(0).texture = REVIEW_FILL
			_scene_text.text = "Q%d results" % mini(done + 1, 4)
			if t == 0:
				_scene_text.text = "Let's review... your quarter."
			elif falling:
				_scene_text.text = "Forecast: down."
			elif t >= QuarterlyReview.SKY:
				_scene_text.text = "Next slide."
			elif t >= QuarterlyReview.WATCH:
				_scene_text.text = "We're out of time."
			elif t >= QuarterlyReview.QUESTIONS:
				_scene_text.text = "Any questions?"
	_deploy_fill.size.x = BAR_WIDTH * part
	_deploy_fill.z_index = -1 if f.data.id == &"project_manager" else 0  # behind the four sections of Morgan's bar
	for bar: CanvasItem in [_deploy_bar, _deploy_fill.get_child(0)]:
		(bar.material as ShaderMaterial).set_shader_parameter(&"alternate", f.data.alternate)


## The close-up rushes in from behind the attacker, drifts, and leaves ahead of them. The title sits in its quiet side.
func _draw_cutin(sim: CombatSim, by: int, f: FighterState) -> void:
	var passed := float(f.attack.freeze - sim.hitstop) if f.frame == 0 else 99.0
	_cutin.texture = _cutin_art(f.data.id)
	_cutin.visible = _cutin.texture != null and passed < 32
	var beside := _cutin.visible
	if beside:
		var side := 1.0 if by == 0 else -1.0
		var enter := 1.0 - smoothstep(0.0, 6.0, passed)
		var leave := smoothstep(26.0, 32.0, passed)
		_cutin.size = Vector2(_wide, _wide * 361.0 / 1400.0)
		_cutin.position = Vector2((WIDTH - _wide) / 2 + side * (_wide * (leave - enter) + (passed - 16.0) * 1.2), 365 - _cutin.size.y / 2)
		_cutin.flip_h = by == 1
		_cutin.material.set_shader_parameter(&"alternate", f.data.alternate)
		_cutin.material.set_shader_parameter(&"rim", Color(0.1, 0.95, 0.82) if f.data.id == &"developer" else energy(f))
		beside = passed < 26
	_scene_title.position = Vector2((20.0 if by == 0 else WIDTH - 420.0) if beside else 0.0, 290.0 if beside else 136.0)
	_scene_title.size = Vector2(400.0 if beside else WIDTH, 150.0 if beside else 70.0)


func _cutin_art(character: StringName) -> Texture2D:
	if not _cutins.has(character):
		var path := "res://assets/characters/%s/cutin.png" % character
		_cutins[character] = load(path) if ResourceLoader.exists(path) else null
	return _cutins[character]


## Holds a layout of its own that can be hidden as a whole.
func _screen() -> Control:
	var screen := Control.new()
	screen.size = Vector2(WIDTH, HEIGHT)
	screen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(screen)
	return screen


func _build_title() -> void:
	_art = _screen()
	_art_back = TextureRect.new()
	_art_back.texture = load("res://assets/art/title.jpg")
	_art_back.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_art_back.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_art.add_child(_art_back)
	_sprite(preload("res://assets/art/officewars_title_logo.png"), 0, Vector2(290, -30), 0.5).reparent(_art)
	_menu = _title_text("", 28, Vector2(290, 186), 700, Color.WHITE)
	_menu.add_theme_font_override(&"font", BODY)
	_picks.append(_title_text("MORGAN GANTT\nProject Manager", 30, Vector2(30, 610), 420, Color(1, 0.8, 0.35)))
	_picks.append(_title_text("DEVIN NULL\nSoftware Developer", 30, Vector2(830, 610), 420, Color(0.4, 1, 0.92)))


func _title_text(text: String, size: int, at: Vector2, width: float, color: Color) -> Label:
	var l := _label(size)
	l.reparent(_art)
	l.text = text
	l.position = at
	l.size.x = width
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_color_override(&"font_color", color)
	return l


func title(right_side: bool, level: String, rival: String) -> void:
	_art.visible = true
	_panel.visible = false
	_hint.text = ""
	_big_time = 0.0
	_picks[0].modulate.a = 0.35 if right_side else 1.0
	_picks[1].modulate.a = 1.0 if right_side else 0.35
	_menu.text = "AGAINST  %s     CPU  %s\n\nLeft / Right  fighter     R  rival     Up / Down  difficulty\nEnter  FIGHT     T  training" % [rival, level]


func clock_in() -> void:
	_menu.text = "Press any key to clock in"


func pause(text: String) -> void:
	_panel.visible = true
	_panel_text.text = text


func close() -> void:
	_art.visible = false
	_panel.visible = false


func hint(text: String) -> void:
	_hint.text = text


## Shows pictures from CALLOUTS with `text` as a caption, or `text` alone in big letters.
func announce(text: String, seconds := 1.4, color := Color.WHITE, art: Array[StringName] = []) -> void:
	for n in _shout_art.size():
		_shout_art[n].visible = n < art.size()
		_shout_art[n].texture = CALLOUTS[art[n]] if n < art.size() else null
	_big.text = text
	_big.visible = text != ""
	_big.add_theme_font_size_override(&"font_size", 84 if art.is_empty() else 40)
	_big.modulate = Color(color, 1)
	_shout.modulate.a = color.a
	_shout.scale = Vector2.ONE * 1.25
	_big_time = seconds


func combo(attacker: int, hits: int) -> void:
	if hits < 2:
		return
	_combos[attacker].text = "%d HITS" % hits
	_combo_time[attacker] = 1.2


func ultimate_ready(who: int) -> void:
	_ready_time[who] = 1.2


func draw(delta: float, sim: CombatSim) -> void:
	for i in 2:
		var f := sim.fighters[i]
		var part := float(f.health) / f.data.health
		var width := FULL * part
		var low := part <= LOW
		_fill(_bars[i], i, width)
		_bars[i].get_child(0).texture.atlas = HEALTH_LOW if low else HEALTH_FILL[i]
		_bars[i].modulate = Color.WHITE.lerp(Color(1.5, 1.5, 1.5), 0.5 + 0.5 * sin(_time * 7.0)) if low else Color.WHITE
		if f.combo == 0 or f.health == 0:
			_fill(_ghosts[i], i, move_toward(_ghosts[i].size.x, width, delta * 400.0) if _ghosts[i].size.x > width else width)
		_names[i].text = f.data.display_name
		_portraits[i].texture = _face(f.data.id, _mood(sim, i))
		_portraits[i].material.set_shader_parameter(&"alternate", f.data.alternate)
		for n in _wins[i].size():
			_wins[i][n].texture = QUARTER_WON[i] if n < f.wins else QUARTER_EMPTY
		_badges[i].visible = low or f.state in [FighterState.S.BLOCK, FighterState.S.BLOCKSTUN]
		_badges[i].texture = BADGE_LOW if low else BADGE_GUARD
		_combo_time[i] -= delta
		_combos[i].visible = _combo_time[i] > 0
		_ready_time[i] -= delta
		_ready_art[i].visible = _ready_time[i] > 0
	# The working day's last hour passes in one round.
	@warning_ignore("integer_division")
	var minute := 60 - ceili(sim.clock / 60.0)
	_clock.text = "6:00 PM" if minute >= 60 else "5:%02d PM" % minute
	_clock.modulate = Color(1, 0.55, 0.5) if minute >= 50 else Color.WHITE
	_timer.texture = TIMER_URGENT if minute >= 50 else TIMER
	if sim.phase in [CombatSim.Phase.INTRO, CombatSim.Phase.FIGHT]:
		_quarter.text = "Q%d" % (sim.fighters[0].wins + sim.fighters[1].wins + 1)
	_time += delta
	_white.color.a = move_toward(_white.color.a, 0.0, delta * 1.6)
	_draw_power(sim)
	_draw_scene(sim)
	_big_time -= delta
	_shout.visible = _big_time > 0
	_shout.scale = _shout.scale.move_toward(Vector2.ONE, delta * 3.0)


## Which expression fits what is happening to this fighter right now.
func _mood(sim: CombatSim, i: int) -> StringName:
	const S := FighterState.S
	var f := sim.fighters[i]
	var star := sim.ultimate_by()
	if star >= 0:
		return &"triumphant" if star == i else &"shocked"
	if f.state == S.LAUNCHED:
		return &"shocked"
	if f.health == 0 or f.state in [S.HITSTUN, S.THROWN, S.KNOCKDOWN]:
		return &"hurt"
	if sim.phase in [CombatSim.Phase.ROUND_END, CombatSim.Phase.MATCH_END] and sim.winner == i:
		return &"triumphant"
	if f.attack and f.attack.id in [&"heavy", &"rising", &"throw"]:
		return &"angry"
	if f.health < 250:
		return &"fake_smile" if f.data.id == &"project_manager" else &"angry"  # Morgan smiles wider as it gets worse
	return &"smug" if f.health - sim.fighters[1 - i].health > 200 else &"neutral"


## A character with only a neutral portrait keeps it for every mood.
func _face(character: StringName, mood: StringName) -> Texture2D:
	var path := "res://assets/characters/%s/face_%s.png"
	if not ResourceLoader.exists(path % [character, mood]):
		mood = &"neutral"
	return load(path % [character, mood])


func _fill(bar: ColorRect, i: int, width: float) -> void:
	# Both bars drain towards the centre of the screen.
	if i == 0:
		bar.offset_left = bar.offset_right - width
	else:
		bar.offset_right = bar.offset_left + width


## Position of something `width` wide on player i's side.
func _side(i: int, at: Vector2, width: float) -> Vector2:
	return at if i == 0 else Vector2(WIDTH - at.x - width, at.y)


func _sprite(texture: Texture2D, i: int, at: Vector2, zoom: float, size := Vector2.ZERO) -> TextureRect:
	var r := TextureRect.new()
	r.texture = texture
	r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	add_child(r)
	r.size = texture.get_size() * zoom if size == Vector2.ZERO and texture else size
	r.position = _side(i, at, r.size.x)
	return r


## Lets a HUD picture follow its fighter's colours, through the `alternate` parameter.
func _recoloured(fragment := "void fragment() { COLOR.rgb = recolour(texture(TEXTURE, UV).rgb); }") -> ShaderMaterial:
	var paint := ShaderMaterial.new()
	if not _shaders.has(fragment):
		_shaders[fragment] = Shader.new()
		_shaders[fragment].code = "shader_type canvas_item;" + SpriteFigure.RECOLOUR + fragment
	paint.shader = _shaders[fragment]
	return paint


func _crop(texture: Texture2D, region: Rect2) -> AtlasTexture:
	var a := AtlasTexture.new()
	a.atlas = texture
	a.region = region
	return a


## A window onto a full-length picture. Narrowing the window hides part of the picture instead of squeezing it.
func _fill_rect(i: int, area: Rect2, texture: Texture2D, keep_right: bool) -> ColorRect:
	var r := ColorRect.new()
	r.color = Color.TRANSPARENT
	r.clip_contents = true
	add_child(r)
	r.position = _side(i, area.position, area.size.x)
	r.size = area.size
	var picture := TextureRect.new()
	picture.texture = texture
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	r.add_child(picture)
	picture.set_anchors_preset(Control.PRESET_TOP_RIGHT if keep_right else Control.PRESET_TOP_LEFT)
	picture.offset_left = -area.size.x if keep_right else 0.0
	picture.offset_right = picture.offset_left + area.size.x
	picture.offset_bottom = area.size.y
	return r


func _text(i: int, at: Vector2, width: float, size: int) -> Label:
	var l := _label(size)
	l.position = _side(i, at, width)
	l.size.x = width
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if i == 0 else HORIZONTAL_ALIGNMENT_RIGHT
	return l


func _label(size: int, font: Font = DISPLAY) -> Label:
	var l := Label.new()
	l.add_theme_font_override(&"font", font)
	l.add_theme_font_size_override(&"font_size", size)
	l.add_theme_constant_override(&"outline_size", maxi(size / 5, 5))
	l.add_theme_color_override(&"font_outline_color", Color(0.05, 0.04, 0.1))
	add_child(l)
	return l
