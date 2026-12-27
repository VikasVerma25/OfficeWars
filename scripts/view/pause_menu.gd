class_name PauseMenu extends MenuScreen
## Pause screen: the controls for keyboard and gamepad, and the moves of the fighter being played.

const TEAL := Color(0.1, 0.92, 0.95)
const GOLD := Color(1, 0.78, 0.15)
const TABS := ["KEYBOARD", "GAMEPAD", "MOVES & COMBOS"]
const TIPS := ["Ultimate requires 3 full power bars.", "START resumes, Y restarts, BACK quits.", "Press the next button as each hit lands."]
const GAP := 12.0
const BARS := "|||"  ## the three power bars, in a row's name

## Name of the row, then what to press: [X] is a key or button, the rest is writing.
const KEYBOARD := [
	[["MOVE", "[A] [D] or [←] [→]"], ["JUMP", "[W] or [↑]"], ["CROUCH", "[S] or [↓]"], ["DASH", "[SHIFT] or Double-tap"],
		["GUARD", "Hold back"], ["LOW GUARD", "Hold back + [S]"]],
	[["LIGHT", "[J] or [Z]"], ["HEAVY", "[K] or [X]"], ["SPECIAL", "[L] or [C]"], ["THROW", "[J] + [K]"],
		["LAUNCHER", "[S] + [K]"], ["ULTIMATE" + BARS, "[U] or [V]"]],
]
const GAMEPAD := [
	[["MOVE", "D-pad or Left stick"], ["JUMP", "[A] or Up"], ["CROUCH", "Down"], ["DASH", "[RB] or Double-tap"],
		["GUARD", "Hold back"], ["LOW GUARD", "Hold back + Down"]],
	[["LIGHT", "[X]"], ["HEAVY", "[Y]"], ["SPECIAL", "[B]"], ["THROW", "[LB]"],
		["LAUNCHER", "Down + [Y]"], ["ULTIMATE" + BARS, "[RT]"]],
]
## Names from docs/characters. tests/test_look.gd plays every combo listed here.
const MOVES := {
	&"developer": [
		[["KEYBOARD SMASH", "[J]"], ["LAPTOP SLAM", "[K]"], ["NULL POINTER", "[S] + [J]"], ["HOTFIX UPPERCUT", "[S] + [K]"],
			["FORCE PUSH", "Jump, [J]"], ["REBASE", "[J] + [K]"]],
		[["KNOWN ISSUE", "[L]"], ["PRODUCTION DEPLOYMENT", "[U]"], ["COMBO", "[J] [J] [K] [L]"], ["LAUNCH COMBO", "[J] [J] [S] + [K]"],
			["ULTIMATE COMBO", "[J] [J] [K] [U]"]],
	],
	&"project_manager": [
		[["QUICK PING", "[J]"], ["SCOPE CREEP PUNCH", "[K]"], ["TRIM THE BACKLOG", "[S] + [J]"], ["ESCALATION", "[S] + [K]"],
			["DROP-IN MEETING", "Jump, [J]"], ["QUICK SYNC", "[J] + [K]"]],
		[["DEADLINE NOTICE", "[L]"], ["DEADLINE BARRAGE", "Toward + [L]"], ["MEETING OVERLOAD", "[S] + [L]"],
			["QUARTERLY REVIEW", "[U]"], ["COMBO", "[J] [J] [K] [L]"], ["ULTIMATE COMBO", "[J] [J] [K] [U]"]],
	],
}

var tab := 0
var _back := ColorRect.new()
var _tabs: Array[Slab] = []
var _pages: Array[Control] = []
var _tip: Label


func _init() -> void:
	size = Vector2(1280, 720)
	mouse_filter = MOUSE_FILTER_IGNORE
	_back.color = Color(0.03, 0.03, 0.09, 0.74)
	_back.size = size
	_back.mouse_filter = MOUSE_FILTER_IGNORE
	add_child(_back)
	_picture("paused", Rect2(410, 84, 875, 92))
	var panel := _slab(self, [Vector2(296, 188), Vector2(1380, 188), Vector2(1447, 270), Vector2(1447, 704), Vector2(1402, 749),
		Vector2(270, 749), Vector2(225, 704), Vector2(225, 270)], Color(DEEP, 0.97))
	panel.line_right = GOLD
	panel.paint(TEAL, 0.8, 2.5)
	_build_tabs()
	for i in TABS.size():
		var page := Control.new()
		page.mouse_filter = MOUSE_FILTER_IGNORE
		add_child(page)
		_pages.append(page)
	_fill(_pages[0], ["MOVEMENT & DEFENSE", "ATTACKS"], KEYBOARD)
	_fill(_pages[1], ["MOVEMENT & DEFENSE", "ATTACKS"], GAMEPAD)
	var tip := _slab(self, [Vector2(584, 682), Vector2(1086, 682), Vector2(1107, 704), Vector2(1086, 726), Vector2(584, 726), Vector2(563, 704)], DEEP)
	tip.paint(GOLD, 0.3, 1.5)
	_picture("icon_bolt", Rect2(608, 686, 28, 36)).modulate = GOLD
	_tip = _text(self, 21, Rect2(636, 682, 450, 44), Color.WHITE)
	_build_foot()


## Opens on the tab that was read last.
func open(fighter: CharacterData) -> void:
	for old in _pages[2].get_children():
		old.free()
	_fill(_pages[2], [fighter.display_name, "SPECIALS & COMBOS"], MOVES[fighter.id], true)
	show_tab(tab)
	visible = true


func show_tab(which: int) -> void:
	tab = posmod(which, TABS.size())
	for i in TABS.size():
		_pages[i].visible = i == tab
		_tabs[i].fill = Color(0.03, 0.45, 0.55) if i == tab else Color(0.05, 0.075, 0.17)
		_tabs[i].paint(TEAL if i == tab else Color(0.35, 0.42, 0.62), 0.8 if i == tab else 0.0, 2.5 if i == tab else 1.5)
		_tabs[i].z_index = 1 if i == tab else 0
	_tip.text = TIPS[tab]


func fit(margin: float) -> void:
	_back.position.x = -margin
	_back.size.x = size.x + margin * 2


func _build_tabs() -> void:
	var shapes: Array = [[Vector2(296, 188), Vector2(672, 188), Vector2(638, 257), Vector2(240, 257)],
		[Vector2(672, 188), Vector2(1015, 188), Vector2(984, 257), Vector2(638, 257)],
		[Vector2(1015, 188), Vector2(1380, 188), Vector2(1437, 257), Vector2(984, 257)]]
	var icons := [["keyboard", Rect2(330, 200, 78, 44)], ["gamepad", Rect2(712, 200, 66, 44)], ["moves", Rect2(1052, 203, 56, 38)]]
	for i in 3:
		var shape: Array[Vector2] = []
		shape.assign(shapes[i])
		_tabs.append(_slab(self, shape, DEEP, (KEY_1 + i) as Key))
		_picture("icon_" + icons[i][0], icons[i][1], _tabs[i])
		_text(_tabs[i], 28, Rect2([420, 788, 1116][i], 194, [192, 162, 250][i], 56), Color.WHITE).text = TABS[i]
	_arrow(Rect2(170, 192, 56, 62), -1, KEY_LEFT, Color.WHITE)
	_arrow(Rect2(1446, 192, 56, 62), 1, KEY_RIGHT, Color.WHITE)


## Two lists side by side. Lists of moves have long names, so there the keys keep to the right.
func _fill(page: Control, headings: Array, lists: Array, moves := false) -> void:
	for side in 2:
		var left: float = [283, 890][side]
		var right: float = [800, 1397][side]
		var colour: Color = [TEAL, GOLD][side]
		var icon := "icon_attack" if side == 1 or moves else "icon_move"
		_picture(icon, Rect2(left - 3, 276, 56, 56), page).modulate = colour
		var heading := _text(page, 33, Rect2(left + 72, 278, right - left - 72, 54), colour)
		heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		heading.text = headings[side]
		for i in lists[side].size():
			var y: float = 341.0 + i * 52.7
			var row: Array = lists[side][i]
			var long := _length(row[1])
			var x: float = right - long if moves else (left + 199 if side == 0 else left + 275)
			var name := _text(page, 27, Rect2(left, y, x - left - 8, 50), Color.WHITE)
			name.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
			name.text = row[0].trim_suffix(BARS)
			_shrink(name, 27)
			if row[0].ends_with(BARS):
				for n in 3:
					var at := Vector2(left + 160 + n * 29, y + 15)
					_slab(page, [at + Vector2(14, 0), at + Vector2(36, 0), at + Vector2(22, 22), at + Vector2(0, 22)], GOLD)
			_press(page, x, y, row[1])
			_slab(page, [Vector2(left - 8, y + 51), Vector2(right, y + 51), Vector2(right, y + 52.5), Vector2(left - 8, y + 52.5)], Color(0.4, 0.5, 0.75, 0.55))
	_slab(page, [Vector2(838, 284), Vector2(840, 284), Vector2(840, 656), Vector2(838, 656)], Color(0.4, 0.5, 0.75, 0.55))


## "[S] or Down" is a key, writing, and that's how it's drawn.
func _press(page: Control, x: float, y: float, what: String) -> void:
	for part in _parts(what):
		var wide := _part_length(part)
		if part.begins_with("["):
			_cap(page, Rect2(x, y + 5, wide, 40), part.substr(1, part.length() - 2), 25, 6)
		else:
			_text(page, 23, Rect2(x, y, wide, 50), Color.WHITE, Hud.BODY).text = part
		x += wide + GAP


func _length(what: String) -> float:
	var long := -GAP
	for part in _parts(what):
		long += _part_length(part) + GAP
	return long


func _part_length(part: String) -> float:
	if part.begins_with("["):
		return maxf(62, _wide(part.substr(1, part.length() - 2), 25) / K + 34)
	return _wide(part, 23, Hud.BODY) / K + 6


func _build_foot() -> void:
	var bar := _slab(self, [Vector2(262, 775), Vector2(1437, 775), Vector2(1392, 860), Vector2(248, 860), Vector2(227, 838)], Color(0.05, 0.08, 0.18, 0.97))
	bar.paint(Color(0.55, 0.68, 0.95), 0.2, 2.0)
	for choice: Array in [[283, 74, "Q", 376, "QUIT TO TITLE", KEY_Q], [642, 74, "R", 736, "RESTART", KEY_R]]:
		_cap(self, Rect2(choice[0], 796, choice[1], 43), choice[2], 26, 7)
		var label := _text(self, 29, Rect2(choice[3], 790, 200, 56), Color.WHITE)
		label.text = choice[4]
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_slab(self, [Vector2(262, 777), Vector2(616, 777), Vector2(580, 858), Vector2(240, 858)], Color.TRANSPARENT, KEY_Q)
	_slab(self, [Vector2(616, 777), Vector2(950, 777), Vector2(914, 858), Vector2(580, 858)], Color.TRANSPARENT, KEY_R)
	for x: float in [590, 902]:
		_slab(self, [Vector2(x + 16, 794), Vector2(x + 18, 794), Vector2(x + 2, 842), Vector2(x, 842)], GOLD)
	var button := _slab(self, [Vector2(965, 775), Vector2(1437, 775), Vector2(1392, 860), Vector2(922, 860)], Color(1, 0.76, 0.12), KEY_ENTER)
	button.paint(Color(1, 0.93, 0.5), 0.8, 2.0)
	var cap := _slab(button, [Vector2(988, 796), Vector2(1104, 796), Vector2(1098, 840), Vector2(982, 840)], DEEP)
	_text(cap, 24, Rect2(982, 795, 122, 46), Color(1, 0.82, 0.3)).text = "ENTER"
	_text(button, 46, Rect2(1112, 780, 204, 76), DEEP).text = "RESUME"
	for n in 2:
		var tip := Vector2(1380 - n * 28, 818)
		_slab(button, [tip + Vector2(-24, -21), tip + Vector2(-12, -21), tip, tip + Vector2(-18, 21), tip + Vector2(-30, 21), tip + Vector2(-12, 0)], DEEP)
