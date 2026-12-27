class_name FighterSelect extends Control
## The first screen: both fighters face to face, a card for everyone, the arena and the computer's level.
## Laid out in the pixels of the reference picture, 1672 x 941. Everything clickable just presses its key.

signal pressed(key: Key)

const K := 1280.0 / 1672.0
const HALF := 836.0
const DIR := "res://assets/art/select/%s.png"
const ART_HEIGHT := 520.0
const DEEP := Color(0.03, 0.045, 0.12)
const DIM := Color(0.27, 0.38, 0.68)
const SLANT := 39.0  ## how far a card leans over its height
const CARD := Vector2(224, 148)  ## including the slant
const PITCH := 199.0
const SLOTS := 7
## What this screen knows about a fighter besides the name: the job, and where the face is in the big picture.
const LOOKS := {
	&"project_manager": {role = "Project Manager", face = Rect2(262, 62, 290, 192)},
	&"developer": {role = "Software Developer", face = Rect2(287, 75, 290, 192)},
}

## A leaning plate, card or button.
class Slab extends Control:
	var points: PackedVector2Array
	var fill := Color.TRANSPARENT
	var line := Color.TRANSPARENT
	var glow := 0.0
	var width := 2.0
	var art: Texture2D
	var area: Rect2  ## the part of `art` that is shown

	func _has_point(at: Vector2) -> bool:
		return Geometry2D.is_point_in_polygon(at, points)

	func _draw() -> void:
		var edge := points + PackedVector2Array([points[0], points[1]])
		if glow > 0.0:  # underneath, so it only shows outside
			for i in 5:
				draw_polyline(edge, Color(line, 0.13 * glow), width + 2.0 + i * 3.0, true)
		if fill.a > 0.0:
			draw_colored_polygon(points, fill)
			if fill.a == 1.0 and line.a == 0.0 and not art:
				draw_polyline(edge, fill, 1.0, true)  # smooth edges
		if art:
			var uvs := PackedVector2Array()
			for p in points:
				uvs.append((area.position + p / size * area.size) / art.get_size())
			draw_polygon(points, [Color.WHITE], uvs, art)
		if line.a > 0.0:
			draw_polyline(edge, line, width, true)

	func paint(new_line: Color, new_glow: float, new_width := 2.0) -> void:
		line = new_line
		glow = new_glow
		width = new_width
		queue_redraw()

var _back := TextureRect.new()
var _floor := ColorRect.new()
var _floor_line := ColorRect.new()
var _heading: Label
var _sides: Array[Control] = []
var _arts: Array[TextureRect] = []
var _plates: Array[Slab] = []
var _tags: Array[Slab] = []
var _names: Array[Label] = []
var _roles: Array[Label] = []
var _cards: Array[Slab] = []
var _frames: Array[Slab] = []
var _card_tags: Array[Slab] = []
var _level: Label
var _fight: Control
var _shown: Array[String] = ["", ""]
var _margin := 0.0
var _time := 0.0


func _init() -> void:
	size = Vector2(1280, 720)
	mouse_filter = MOUSE_FILTER_IGNORE  # the first click anywhere starts the sound
	var sky := GradientTexture2D.new()
	sky.fill = GradientTexture2D.FILL_RADIAL
	sky.fill_from = Vector2(0.5, 0.35)
	sky.fill_to = Vector2(1.05, 0.9)
	sky.gradient = Gradient.new()
	sky.gradient.colors = PackedColorArray([Color(0.045, 0.08, 0.17), DEEP])
	_back.texture = sky
	_back.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	add_child(_back)
	for i in 2:
		_build_side(i)
	_picture("versus", Rect2(714, 145, 254, 275))
	var logo := _picture("", Rect2(594, -10, 484, 173))
	logo.texture = preload("res://assets/art/officewars_title_logo.png")
	_heading = _text(self, 24, Rect2(536, 121, 600, 40), Color.WHITE)
	for x: float in [562, 1014]:
		_slab(self, [Vector2(x, 140), Vector2(x + 96, 140), Vector2(x + 96, 142), Vector2(x, 142)], Color(1, 0.75, 0.3, 0.8))
	_build_middle()
	_build_cards()
	_build_foot()


func _process(delta: float) -> void:
	_time += delta
	_fight.modulate = Color.WHITE * (1.06 + 0.06 * sin(_time * 3.0))


## Both fighters and the bar at the bottom reach the edges of a wider window. The rest stays in the middle.
func fit(margin: float) -> void:
	_margin = margin
	for cover: Control in [_back, _floor, _floor_line]:
		cover.position.x = -margin
		cover.size.x = size.x + margin * 2
	for i in 2:
		_sides[i].position.x = _home(i)


func _home(side: int) -> float:
	return -_margin if side == 0 else _margin


## `fighters` are all that can be picked. Shows who plays, who they meet, and how good the computer is.
func show_choice(fighters: Array[CharacterData], me: int, rival: int, level: String, waiting: bool) -> void:
	_heading.text = "PRESS ANY KEY TO CLOCK IN" if waiting else "F I G H T E R   S E L E C T"
	_level.text = level
	for i in 2:
		_show_side(i, fighters[me if i == 0 else rival])
	for i in SLOTS:
		var here := i < fighters.size()
		var picked := i == me or i == rival
		_card_tags[i].visible = picked
		_frames[i].paint(Hud.colour(fighters[i]) if picked else DIM, 1.0 if picked else 0.0, 7.0 if picked else 3.0)
		_cards[i].self_modulate = Color.WHITE if picked or not here else Color(0.62, 0.62, 0.7)
		if not here:
			continue
		_cards[i].art = load(DIR % fighters[i].id)
		_cards[i].area = LOOKS[fighters[i].id].face
		_cards[i].material.set_shader_parameter(&"alternate", fighters[i].alternate)
		_cards[i].queue_redraw()
		_card_tags[i].fill = Hud.colour(fighters[i])
		_card_tags[i].queue_redraw()
		(_card_tags[i].get_child(0) as Label).text = "P1" if i == me else "CPU"


func _show_side(i: int, fighter: CharacterData) -> void:
	if _shown[i] == fighter.display_name:
		return
	var colour := Hud.colour(fighter)
	_arts[i].texture = load(DIR % fighter.id)
	_arts[i].material.set_shader_parameter(&"alternate", fighter.alternate)
	_plates[i].paint(colour, 1.0, 3.0)
	_tags[i].fill = colour
	_tags[i].queue_redraw()
	_names[i].text = fighter.display_name
	# Long names get smaller letters instead of a longer plate.
	var letters := 44
	while _names[i].get_theme_font(&"font").get_string_size(fighter.display_name, HORIZONTAL_ALIGNMENT_LEFT, -1, letters).x > _names[i].size.x - 6:
		letters -= 1
	_names[i].add_theme_font_size_override(&"font_size", letters)
	_roles[i].text = LOOKS[fighter.id].role
	_roles[i].add_theme_color_override(&"font_color", colour)
	if _shown[i] != "" and is_inside_tree():
		_sides[i].position.x = _home(i) + (-70.0 if i == 0 else 70.0)
		_sides[i].modulate.a = 0.0
		var slide := create_tween().set_parallel().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
		slide.tween_property(_sides[i], ^"position:x", _home(i), 0.25)
		slide.tween_property(_sides[i], ^"modulate:a", 1.0, 0.15)
	_shown[i] = fighter.display_name


func _build_side(i: int) -> void:
	var side := Control.new()
	side.mouse_filter = MOUSE_FILTER_IGNORE
	add_child(side)
	_sides.append(side)
	var art := _picture("", Rect2(0 if i == 0 else HALF, 0, HALF, ART_HEIGHT))
	art.flip_h = i == 1  # everybody is painted looking right
	art.material = Hud.recoloured()
	art.reparent(side)
	_arts.append(art)
	# The computer's side mirrors ours, except that writing still leans the same way.
	var plate: Array[Vector2] = [Vector2(52, 512), Vector2(566, 512), Vector2(510, 628), Vector2(-4, 628)]
	var tag: Array[Vector2] = [Vector2(47, 541), Vector2(137, 541), Vector2(115, 588), Vector2(25, 588)]
	if i == 1:
		plate = [Vector2(1174, 512), Vector2(1688, 512), Vector2(1632, 628), Vector2(1118, 628)]
		tag = [Vector2(1557, 541), Vector2(1657, 541), Vector2(1635, 588), Vector2(1535, 588)]
	_plates.append(_slab(side, plate, Color(DEEP, 0.95), KEY_NONE if i == 0 else KEY_R))
	_tags.append(_slab(side, tag, Color.WHITE))
	_text(_tags[i], 26, Rect2(tag[3].x, tag[0].y, tag[1].x - tag[3].x, 47), DEEP).text = "P1" if i == 0 else "CPU"
	_names.append(_text(side, 44, Rect2(146, 520, 380, 66) if i == 0 else Rect2(1150, 520, 376, 66), Color.WHITE))
	_roles.append(_text(side, 24, Rect2(146, 578, 374, 40) if i == 0 else Rect2(1150, 578, 376, 40), Color.WHITE))
	for label: Label in [_names[i], _roles[i]]:
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT if i == 0 else HORIZONTAL_ALIGNMENT_RIGHT


func _build_middle() -> void:
	var gold := Color(1, 0.8, 0.3)
	var teal := Color(0.45, 0.95, 0.95)
	var frame := _slab(self, [Vector2(620, 456), Vector2(1054, 456), Vector2(1096, 502), Vector2(1096, 582), Vector2(1062, 617),
		Vector2(612, 617), Vector2(578, 582), Vector2(578, 502)], Color(DEEP, 0.95))
	frame.paint(gold, 0.6)
	var view := _slab(self, [Vector2(600, 470), Vector2(1074, 470), Vector2(1074, 604), Vector2(600, 604)], DEEP)
	view.art = preload("res://assets/art/arena.jpg")
	view.area = Rect2(0, 130, 1672, 1672.0 * 134 / 474)
	var shade := _slab(self, [Vector2(600, 566), Vector2(1074, 566), Vector2(1074, 604), Vector2(600, 604)], Color(DEEP, 0.7))
	_text(shade, 25, Rect2(600, 564, 474, 42), Color.WHITE).text = "CORNER OFFICE"
	var sign := _slab(self, [Vector2(775, 427), Vector2(897, 427), Vector2(912, 444), Vector2(897, 461), Vector2(775, 461), Vector2(760, 444)], DEEP)
	sign.paint(gold, 0.3, 1.5)
	_text(sign, 21, Rect2(760, 427, 152, 34), Color.WHITE).text = "ARENA"
	var level := _slab(self, [Vector2(658, 629), Vector2(1014, 629), Vector2(1028, 649), Vector2(1014, 669), Vector2(658, 669), Vector2(644, 649)], Color(DEEP, 0.95))
	level.paint(teal, 0.3, 1.5)
	_text(level, 20, Rect2(664, 630, 130, 38), Color(0.75, 0.82, 0.95)).text = "CPU LEVEL"
	_level = _text(level, 22, Rect2(832, 630, 142, 38), Color.WHITE)
	_arrow(Rect2(800, 630, 32, 38), -1, KEY_DOWN, gold)
	_arrow(Rect2(974, 630, 32, 38), 1, KEY_UP, gold)


func _build_cards() -> void:
	var left := 117.0
	_arrow(Rect2(66, 716, 56, 98), -1, KEY_LEFT, Color.WHITE)
	_arrow(Rect2(1554, 716, 56, 98), 1, KEY_RIGHT, Color.WHITE)
	for i in SLOTS:
		var at := Vector2(left + i * PITCH, 690)
		var shape: Array[Vector2] = [at + Vector2(SLANT, 0), at + Vector2(CARD.x, 0), at + Vector2(CARD.x - SLANT, CARD.y), at + Vector2(0, CARD.y)]
		_frames.append(_slab(self, shape, DEEP))  # its inner half is under the picture
		var card := _slab(self, shape, Color(0.06, 0.09, 0.2))
		card.art = preload("res://assets/art/select/locked.png")
		card.area = Rect2(clampi(i - 3, 0, 3) * CARD.x, 0, CARD.x, CARD.y)
		card.material = Hud.recoloured()
		_cards.append(card)
		var tag := _slab(self, [at + Vector2(CARD.x - 62, 2), at + Vector2(CARD.x - 2, 2), at + Vector2(CARD.x - 11, 35), at + Vector2(CARD.x - 71, 35)], Color.WHITE)
		_text(tag, 19, Rect2(at + Vector2(CARD.x - 71, 2), Vector2(69, 33)), DEEP)
		_card_tags.append(tag)


## Cards of fighters who can be picked listen to the mouse.
func open_cards(count: int) -> void:
	for i in count:
		_listen(_frames[i], (KEY_1 + i) as Key)


func _build_foot() -> void:
	_floor.color = Color(0.02, 0.03, 0.09, 0.9)
	_floor.position.y = 862 * K
	_floor.size.y = 720 - _floor.position.y
	_floor_line.color = DIM
	_floor_line.position.y = 861 * K
	_floor_line.size.y = 1.5
	add_child(_floor)
	add_child(_floor_line)
	for cover in [_back, _floor, _floor_line]:
		cover.mouse_filter = MOUSE_FILTER_IGNORE
	_back.size = size
	var x := 42.0
	for hint: Array in [[["←", "→"], "Fighter", KEY_RIGHT], [["R"], "Rival", KEY_R], [["↑", "↓"], "Level", KEY_UP]]:
		x = _hint(x, hint[0], hint[1], hint[2]) + 26
		_slab(self, [Vector2(x + 7, 880), Vector2(x + 9, 880), Vector2(x, 912), Vector2(x - 2, 912)], Color(1, 0.75, 0.3, 0.8))
		x += 34
	_hint(x, ["M"], "Mute", KEY_M)
	_hint(1066, ["T"], "Training", KEY_T)
	var button := _slab(self, [Vector2(1292, 866), Vector2(1656, 866), Vector2(1634, 926), Vector2(1270, 926)], Color(1, 0.76, 0.12), KEY_ENTER)
	button.paint(Color(1, 0.93, 0.5), 0.8)
	_fight = button
	var cap := _slab(button, [Vector2(1319, 880), Vector2(1405, 880), Vector2(1405, 911), Vector2(1319, 911)], DEEP)
	_text(cap, 19, Rect2(1319, 879, 86, 33), Color(1, 0.82, 0.3)).text = "ENTER"
	_text(button, 40, Rect2(1410, 862, 160, 66), DEEP).text = "FIGHT"
	for n in 2:
		var tip := Vector2(1622 - n * 22, 896)
		_slab(button, [tip + Vector2(-20, -17), tip + Vector2(-10, -17), tip, tip + Vector2(-16, 17), tip + Vector2(-26, 17), tip + Vector2(-11, 0)], DEEP)


## Key caps with what they do. Returns where it ends.
func _hint(x: float, keys: Array, text: String, key: Key) -> float:
	var from := x
	for cap: String in keys:
		var shape := _slab(self, [Vector2(x, 881), Vector2(x + 42, 881), Vector2(x + 42, 911), Vector2(x, 911)], DEEP)
		shape.paint(Color(0.85, 0.9, 1), 0.0, 1.5)
		if cap in ["←", "→", "↑", "↓"]:  # the font has no arrows
			var way: Vector2 = {"←": Vector2.LEFT, "→": Vector2.RIGHT, "↑": Vector2.UP, "↓": Vector2.DOWN}[cap]
			var mid := Vector2(x + 21, 896)
			var across := way.orthogonal()
			_slab(self, [mid + way * 10, mid + across * 7, mid + across * 2, mid - way * 10 + across * 2, mid - way * 10 - across * 2, mid - across * 2, mid - across * 7], Color.WHITE)
		else:
			_text(self, 19, Rect2(x, 880, 42, 32), Color.WHITE).text = cap
		x += 50
	var label := _text(self, 23, Rect2(x + 6, 876, 200, 40), Color.WHITE)
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	var end := x + 6 + label.get_theme_font(&"font").get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 23).x / K
	_slab(self, [Vector2(from, 872), Vector2(end, 872), Vector2(end, 920), Vector2(from, 920)], Color.TRANSPARENT, key)
	return end


func _arrow(area: Rect2, way: int, key: Key, colour: Color) -> void:
	var mid := area.get_center()
	var tall := minf(area.size.y * 0.32, 32)
	var deep := tall * 0.62 * way
	var thick := tall * 0.42 * way
	_slab(self, [mid + Vector2(-deep, -tall), mid + Vector2(-deep + thick, -tall), mid + Vector2(deep, 0), mid + Vector2(-deep + thick, tall),
		mid + Vector2(-deep, tall), mid + Vector2(deep - thick, 0)], colour)
	_slab(self, [area.position, Vector2(area.end.x, area.position.y), area.end, Vector2(area.position.x, area.end.y)], Color.TRANSPARENT, key)


## `corners` are in the pixels of the reference picture. With a key, clicking it presses that key.
func _slab(to: Control, corners: Array[Vector2], fill: Color, key := KEY_NONE) -> Slab:
	var slab := Slab.new()
	var box := Rect2(corners[0], Vector2.ZERO)
	for corner in corners:
		box = box.expand(corner)
	for corner in corners:
		slab.points.append((corner - box.position) * K)
	slab.fill = fill
	slab.size = box.size * K
	slab.mouse_filter = MOUSE_FILTER_IGNORE
	to.add_child(slab)
	slab.position = box.position * K - _origin(to)
	if key != KEY_NONE:
		_listen(slab, key)
	return slab


func _listen(slab: Slab, key: Key) -> void:
	slab.mouse_filter = MOUSE_FILTER_STOP
	slab.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	slab.gui_input.connect(func(event: InputEvent) -> void:
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			pressed.emit(key))


func _text(to: Control, letters: int, area: Rect2, colour: Color) -> Label:
	var label := Hud.lettering(letters)
	label.add_theme_color_override(&"font_color", colour)
	if colour == DEEP:
		label.add_theme_constant_override(&"outline_size", 0)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	to.add_child(label)
	label.position = area.position * K - _origin(to)
	label.size = area.size * K
	return label


func _picture(file: String, area: Rect2) -> TextureRect:
	var picture := TextureRect.new()
	if file:
		picture.texture = load(DIR % file)
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.mouse_filter = MOUSE_FILTER_IGNORE
	add_child(picture)
	picture.position = area.position * K
	picture.size = area.size * K
	return picture


## Where a holder sits on the screen before anything slides.
func _origin(node: Control) -> Vector2:
	var at := Vector2.ZERO
	while node != self:
		at += node.position
		node = node.get_parent()
	return at
