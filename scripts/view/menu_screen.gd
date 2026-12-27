class_name MenuScreen extends Control
## What the menus are drawn with: leaning plates, key caps, lettering. Laid out in the pixels of the owner's pictures,
## 1672 x 941. Everything clickable just presses its key.

signal pressed(key: Key)

const K := 1280.0 / 1672.0
const DIR := "res://assets/art/select/%s.png"
const DEEP := Color(0.03, 0.045, 0.12)
const DIM := Color(0.27, 0.38, 0.68)

## A leaning plate, card or button.
class Slab extends Control:
	var points: PackedVector2Array
	var fill := Color.TRANSPARENT
	var line := Color.TRANSPARENT
	var line_right := Color.TRANSPARENT  ## when set, the outline changes to it from left to right
	var glow := 0.0
	var width := 2.0
	var art: Texture2D
	var area: Rect2  ## the part of `art` that is shown

	func _has_point(at: Vector2) -> bool:
		return Geometry2D.is_point_in_polygon(at, points)

	func _draw() -> void:
		var edge := points + PackedVector2Array([points[0], points[1]])
		var outline := PackedColorArray()
		for p in edge:
			outline.append(line.lerp(line_right, p.x / size.x) if line_right.a > 0.0 else line)
		if glow > 0.0:  # underneath, so it only shows outside
			for i in 5:
				var faint := outline.duplicate()
				for n in faint.size():
					faint[n].a = 0.13 * glow
				draw_polyline_colors(edge, faint, width + 2.0 + i * 3.0, true)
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
			draw_polyline_colors(edge, outline, width, true)

	func paint(new_line: Color, new_glow: float, new_width := 2.0) -> void:
		line = new_line
		glow = new_glow
		width = new_width
		queue_redraw()


## Smaller letters until the text fits its label.
func _shrink(label: Label, letters: int) -> void:
	while _wide(label.text, letters) > label.size.x - 6:
		letters -= 1
	label.add_theme_font_size_override(&"font_size", letters)


## Width of a text on the screen.
func _wide(text: String, letters: int, font: Font = Hud.DISPLAY) -> float:
	return font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, letters).x


## Splits "[S] or Down" into keys and writing.
static func _parts(what: String) -> PackedStringArray:
	var parts := PackedStringArray()
	for found in RegEx.create_from_string("\\[[^\\]]+\\]|[^\\[ ][^\\[]*").search_all(what):
		parts.append(found.get_string().strip_edges())
	return parts


## A key or button with its name on it. `cut` takes the corners off.
func _cap(to: Control, area: Rect2, cap: String, letters: int, cut := 0.0) -> void:
	var a := area.position
	var b := area.end
	var shape: Array[Vector2] = [a, Vector2(b.x, a.y), b, Vector2(a.x, b.y)]
	if cut > 0.0:
		shape = [Vector2(a.x + cut, a.y), Vector2(b.x - cut, a.y), Vector2(b.x, a.y + cut), Vector2(b.x, b.y - cut),
			Vector2(b.x - cut, b.y), Vector2(a.x + cut, b.y), Vector2(a.x, b.y - cut), Vector2(a.x, a.y + cut)]
	_slab(to, shape, DEEP).paint(Color(0.85, 0.9, 1), 0.0, 1.5)
	if cap in ["←", "→", "↑", "↓"]:  # the font has no arrows
		var way: Vector2 = {"←": Vector2.LEFT, "→": Vector2.RIGHT, "↑": Vector2.UP, "↓": Vector2.DOWN}[cap]
		var mid := area.get_center()
		var across := way.orthogonal()
		_slab(to, [mid + way * 10, mid + across * 7, mid + across * 2, mid - way * 10 + across * 2, mid - way * 10 - across * 2, mid - across * 2, mid - across * 7], Color.WHITE)
	else:
		_text(to, letters, area.grow_individual(0, 1, 0, 1), Color.WHITE).text = cap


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


func _text(to: Control, letters: int, area: Rect2, colour: Color, font: Font = Hud.DISPLAY) -> Label:
	var label := Hud.lettering(letters, font)
	label.add_theme_color_override(&"font_color", colour)
	if colour == DEEP:
		label.add_theme_constant_override(&"outline_size", 0)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	to.add_child(label)
	label.position = area.position * K - _origin(to)
	label.size = area.size * K
	return label


func _picture(file: String, area: Rect2, to: Control = self) -> TextureRect:
	var picture := TextureRect.new()
	if file:
		picture.texture = load(DIR % file)
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.mouse_filter = MOUSE_FILTER_IGNORE
	to.add_child(picture)
	picture.position = area.position * K - _origin(to)
	picture.size = area.size * K
	return picture


## Where a holder sits on the screen before anything slides.
func _origin(node: Control) -> Vector2:
	var at := Vector2.ZERO
	while node != self:
		at += node.position
		node = node.get_parent()
	return at
