class_name Hud extends CanvasLayer

const FULL := 390.0
const EDGE := 120.0
const PORTRAIT := 84.0

var _bars: Array[ColorRect] = []
var _ghosts: Array[ColorRect] = []
var _names: Array[Label] = []
var _portraits: Array[TextureRect] = []
var _wins: Array[Label] = []
var _combos: Array[Label] = []
var _combo_time := [0.0, 0.0]
var _clock: Label
var _powers: Array[Array] = [[], []]  ## three bar fills for each fighter
var _power_labels: Array[Label] = []
var _white: ColorRect
var _scene: Control  ## title and progress of an ultimate
var _scene_title: Label
var _scene_text: Label
var _scene_fill: ColorRect
var _time := 0.0
var _warming := 10
var _big: Label
var _big_time := 0.0
var _hint: Label
var _panel: ColorRect
var _art: TextureRect
var _menu: Label
var _picks: Array[Label] = []
var _panel_text: Label


func _ready() -> void:
	for i in 2:
		var side := Control.PRESET_TOP_LEFT if i == 0 else Control.PRESET_TOP_RIGHT
		_rect(side, i, 26, FULL + 8, 34, Color(0.05, 0.05, 0.08, 0.85))
		_ghosts.append(_rect(side, i, 30, FULL, 26, Color(0.9, 0.2, 0.15)))
		_bars.append(_rect(side, i, 30, FULL, 26, Color(1, 0.8, 0.2)))
		_names.append(_text(side, i, 62, 22))
		var frame := _rect(side, i, 24, PORTRAIT + 8, PORTRAIT + 8, Color(1, 0.8, 0.2))
		var face := TextureRect.new()
		face.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		face.position = Vector2(4, 4)
		face.size = Vector2(PORTRAIT, PORTRAIT)
		var paint := ShaderMaterial.new()
		paint.shader = Shader.new()
		paint.shader.code = "shader_type canvas_item;" + SpriteFigure.RECOLOUR + "void fragment() { COLOR.rgb = recolour(texture(TEXTURE, UV).rgb); }"
		face.material = paint
		frame.add_child(face)
		frame.offset_left = 22.0 if i == 0 else -22.0 - PORTRAIT - 8
		frame.offset_right = frame.offset_left + PORTRAIT + 8
		_portraits.append(face)
		_wins.append(_text(side, i, 90, 20))
		_combos.append(_text(side, i, 200, 40))
	_clock = _label(34)
	_clock.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_clock.position += Vector2(-100, 22)
	_clock.size = Vector2(200, 46)
	_clock.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_big = _label(84)
	_big.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_big.offset_bottom = -390
	_big.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_big.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_hint = _label(18)
	_hint.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	_hint.offset_top = -36
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_build_power()
	_build_scene()
	_build_title()
	_panel = ColorRect.new()
	_panel.color = Color(0.04, 0.04, 0.09, 0.86)
	_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_panel)
	_panel_text = _label(23)
	_panel_text.reparent(_panel)
	_panel_text.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_panel_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_panel_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER


func _build_power() -> void:
	for i in 2:
		for n in FighterState.METER_MAX / FighterState.BAR:
			var back := _power_rect(i, n, 0, Color(0.05, 0.05, 0.08, 0.85))
			back.name = "PowerBack"
			_powers[i].append(_power_rect(i, n, 3, Color.WHITE))
		var l := _label(20)
		l.set_anchors_preset(Control.PRESET_BOTTOM_LEFT if i == 0 else Control.PRESET_BOTTOM_RIGHT)
		l.offset_left = 26.0 if i == 0 else -326.0
		l.offset_right = l.offset_left + 300
		l.offset_top = -78
		l.offset_bottom = -50
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if i == 0 else HORIZONTAL_ALIGNMENT_RIGHT
		_power_labels.append(l)


## Bars count outwards from the screen edge.
func _power_rect(i: int, n: int, inset: float, color: Color) -> ColorRect:
	var r := ColorRect.new()
	r.color = color
	add_child(r)
	r.set_anchors_preset(Control.PRESET_BOTTOM_LEFT if i == 0 else Control.PRESET_BOTTOM_RIGHT)
	r.offset_left = 24.0 + n * 102 + inset if i == 0 else -24.0 - n * 102 - 98 + inset
	r.offset_right = r.offset_left + 98 - inset * 2
	r.offset_top = -46.0 + inset
	r.offset_bottom = -24.0 - inset
	return r


func _build_scene() -> void:
	_white = ColorRect.new()
	_white.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_white.color = Color(1, 1, 1, 0)
	_white.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_white)
	_scene = Control.new()
	_scene.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_scene)
	_scene_title = _label(54)
	_scene_text = _label(26)
	for row: Array in [[_scene_title, 104.0, 70.0], [_scene_text, 590.0, 36.0]]:
		var l: Label = row[0]
		l.reparent(_scene)
		l.set_anchors_preset(Control.PRESET_TOP_WIDE)
		l.offset_left = 0
		l.offset_right = 0
		l.offset_top = row[1]
		l.offset_bottom = row[1] + row[2]
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var back := ColorRect.new()
	back.color = Color(0.03, 0.04, 0.08, 0.9)
	_scene.add_child(back)
	back.set_anchors_preset(Control.PRESET_CENTER_TOP)
	back.offset_left = -260
	back.offset_right = 260
	back.offset_top = 632
	back.offset_bottom = 660
	_scene_fill = ColorRect.new()
	_scene_fill.position = Vector2(4, 4)
	_scene_fill.size = Vector2(0, 20)
	back.add_child(_scene_fill)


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
				fill.offset_right = fill.offset_left + 92 * part
			else:
				fill.offset_left = fill.offset_right - 92 * part
			var color := energy(f)
			fill.color = color.lerp(Color.WHITE, 0.55 * glow) if full else (color if part == 1.0 else color.darkened(0.35))
		_power_labels[i].text = ("U  ULTIMATE READY" if i == 0 else "ULTIMATE READY") if full else "POWER"
		_power_labels[i].modulate = energy(f).lerp(Color.WHITE, glow) if full else Color(0.85, 0.85, 0.9)


func _draw_scene(sim: CombatSim) -> void:
	if _warming > 0:
		# Draw every title once, too faint to see: preparing big letters mid-fight causes a hitch.
		_warming -= 1
		_scene_title.text = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
		_scene.modulate.a = 0.01
		announce(_scene_title.text if _warming > 0 else "", 0.1, Color(1, 1, 1, 0.01))
		return
	var by := sim.ultimate_by()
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
	_scene_fill.color = energy(f)
	_scene_fill.get_parent().visible = t > 0
	match f.data.id:
		&"developer":
			# The joke: everything waits at 99%.
			part = minf(clampf(float(t) / f.attack.beats[-1].x, 0, 1), 0.99)
			_scene_text.text = "Deploying on a Friday..." if t == 0 else "Deploying to production  %d%%" % int(part * 100)
			if t > f.attack.beats[-1].x + 24:
				_scene_text.text += "  ..."
		&"project_manager":
			_scene_text.text = "Let's review... your quarter." if t == 0 else ("Next slide." if done == f.attack.beats.size() else "Q%d results" % (done + 1))
	_scene_fill.size.x = 512 * part


func _build_title() -> void:
	_art = TextureRect.new()
	_art.texture = load("res://assets/art/title.jpg")
	_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_art)
	_title_text("OFFICEWARS", 92, Vector2(290, 40), 700, Color(1, 0.86, 0.35))
	_menu = _title_text("", 24, Vector2(290, 170), 700, Color.WHITE)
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


func title(right_side: bool, level: String) -> void:
	_art.visible = true
	_panel.visible = false
	_hint.text = ""
	_big_time = 0.0
	_picks[0].modulate.a = 0.35 if right_side else 1.0
	_picks[1].modulate.a = 1.0 if right_side else 0.35
	_menu.text = "CPU:  %s\n\nLeft / Right  fighter     Up / Down  difficulty\nEnter  FIGHT     T  training" % level


func pause(text: String) -> void:
	_panel.visible = true
	_panel_text.text = text


func close() -> void:
	_art.visible = false
	_panel.visible = false


func hint(text: String) -> void:
	_hint.text = text


func announce(text: String, seconds := 1.4, color := Color.WHITE) -> void:
	_big.text = text
	_big.modulate = color
	_big_time = seconds


func combo(attacker: int, hits: int) -> void:
	if hits < 2:
		return
	_combos[attacker].text = "%d HITS" % hits
	_combo_time[attacker] = 1.2


func draw(delta: float, sim: CombatSim) -> void:
	for i in 2:
		var f := sim.fighters[i]
		var width := FULL * f.health / f.data.health
		_fill(_bars[i], i, width)
		if f.combo == 0:
			_fill(_ghosts[i], i, move_toward(_ghosts[i].size.x, width, delta * 400.0) if _ghosts[i].size.x > width else width)
		_names[i].text = f.data.display_name
		_portraits[i].texture = _face(f.data.id, _mood(sim, i))
		_portraits[i].material.set_shader_parameter(&"alternate", f.data.alternate)
		_wins[i].text = "QUARTERS WON: %d" % f.wins
		_combo_time[i] -= delta
		_combos[i].visible = _combo_time[i] > 0
	# The working day's last hour passes in one round.
	@warning_ignore("integer_division")
	var minute := 60 - ceili(sim.clock / 60.0)
	_clock.text = "6:00 PM" if minute >= 60 else "5:%02d PM" % minute
	_clock.modulate = Color(1, 0.35, 0.3) if minute >= 50 else Color.WHITE
	_time += delta
	_white.color.a = move_toward(_white.color.a, 0.0, delta * 1.6)
	_draw_power(sim)
	_draw_scene(sim)
	_big_time -= delta
	_big.visible = _big_time > 0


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
	if (f.attack and f.attack.id in [&"heavy", &"rising", &"throw"]) or f.health < 250:
		return &"angry"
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
		bar.offset_left = EDGE + FULL - width
		bar.offset_right = EDGE + FULL
	else:
		bar.offset_left = -EDGE - FULL
		bar.offset_right = -EDGE - FULL + width


func _rect(preset: Control.LayoutPreset, i: int, top: float, width: float, height: float, color: Color) -> ColorRect:
	var r := ColorRect.new()
	r.color = color
	add_child(r)
	_place(r, preset, i, top, width, height)
	return r


func _text(preset: Control.LayoutPreset, i: int, top: float, size: int) -> Label:
	var l := _label(size)
	_place(l, preset, i, top, FULL, size * 1.4)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if i == 0 else HORIZONTAL_ALIGNMENT_RIGHT
	return l


func _place(c: Control, preset: Control.LayoutPreset, i: int, top: float, width: float, height: float) -> void:
	c.set_anchors_preset(preset)
	var edge := EDGE - (width - FULL) / 2
	c.offset_left = edge if i == 0 else -edge - width
	c.offset_right = c.offset_left + width
	c.offset_top = top
	c.offset_bottom = top + height


func _label(size: int) -> Label:
	var l := Label.new()
	l.add_theme_font_size_override(&"font_size", size)
	l.add_theme_constant_override(&"outline_size", maxi(size / 5, 5))
	l.add_theme_color_override(&"font_outline_color", Color(0.05, 0.04, 0.1))
	add_child(l)
	return l
