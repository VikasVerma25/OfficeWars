class_name KeyHints extends MenuScreen
## The line at the bottom of a fight: gold keys, white words. It glows once the match is over and nothing else moves.

const GOLD := Color(1, 0.8, 0.25)
const TOP := 893.0
const TALL := 36.0

var glowing := false
var _strip: Slab
var _time := 0.0


func _init() -> void:
	size = Vector2(1280, 720)
	mouse_filter = MOUSE_FILTER_IGNORE


func _process(delta: float) -> void:
	if glowing and _strip:
		_time += delta
		_strip.paint(GOLD, 1.7 - 1.4 * cos(_time * 4.0), 3.0)


## "[P] Pause" is a key and what it does.
func show_keys(what: String, glow := false) -> void:
	for old in get_children():
		old.free()
	_strip = null
	glowing = glow
	_time = 0.0
	if what == "":
		return
	var parts := _parts(what)
	var long := 0.0
	for part in parts:
		long += _space(part)
	var x := 836 - long / 2
	var ends := Vector2(x - 16, x + long - 4)
	_strip = _slab(self, [Vector2(ends.x, TOP), Vector2(ends.y + 12, TOP), Vector2(ends.y, TOP + TALL), Vector2(ends.x - 12, TOP + TALL)], Color(DEEP, 0.9 if glow else 0.7))
	for part in parts:
		var wide := _space(part)
		if part.begins_with("["):
			var cap := Rect2(x, TOP + 5, wide - 10, TALL - 10)
			_slab(self, [cap.position, Vector2(cap.end.x, cap.position.y), cap.end, Vector2(cap.position.x, cap.end.y)], GOLD)
			_text(self, 17, cap, DEEP).text = _name(part)
		else:
			var word := _text(self, 18, Rect2(x, TOP, wide, TALL), Color.WHITE, Hud.BODY)
			word.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
			word.text = part
		x += wide


## Room for a part, with the gap after it: a small one after a key, a wide one before the next key.
func _space(part: String) -> float:
	if part.begins_with("["):
		return maxf(28, _wide(_name(part), 17) / K + 16) + 10
	return _wide(part, 18, Hud.BODY) / K + 30


func _name(part: String) -> String:
	return part.trim_prefix("[").trim_suffix("]")
