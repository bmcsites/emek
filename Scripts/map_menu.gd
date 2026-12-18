extends CanvasLayer
## The map screen (autoload "MapMenu"). Tab, M or Esc opens/closes it on the yard screens and in the rooms.
## The map picture (map-bw.png) is shown in sepia; only the area of the scene the player is in is
## drawn from map-color.png. Under the map: the bag (inventory slots) and the game details
## (character, place, tasks). The game is paused while the map is open.
## All positions below are pixels of the map pictures (1670x941).

const MAP_BW := "res://Assets/map/map-bw.png"
const MAP_COLOR := "res://Assets/map/map-color.png"
const MAP_SIZE := Vector2(1670, 941)

## map areas, each a list of rectangles
const AREAS := {
	"gate": [Rect2(40, 15, 340, 330), Rect2(40, 345, 215, 235)],
	"cort": [Rect2(380, 225, 875, 120), Rect2(255, 345, 1005, 235)],
	"row1": [Rect2(425, 15, 340, 210)],
	"row2": [Rect2(860, 15, 345, 210)],
	"club": [Rect2(1255, 15, 370, 565)],
}
## scene -> [map area, place name]
const PLACES := {
	"res://Scenes/yard/gate.tscn": ["gate", "השער"],
	"res://Scenes/yard/cort.tscn": ["cort", "החצר"],
	"res://Scenes/yard/club.tscn": ["club", "המועדון"],
	"res://Scenes/yard/building_row_1.tscn": ["row1", "שורת הבניינים הירוקה"],
	"res://Scenes/yard/building_row_2.tscn": ["row2", "שורת הבניינים הכחולה"],
	"res://Scenes/yard/room515.tscn": ["row1", "חדר 515"],
	"res://Scenes/rooms/taliRoom.tscn": ["row1", "החדר של תו ומלי"],
	"res://Scenes/rooms/ShiranRoom.tscn": ["row1", "החדר של בירן"],
}
const NAMES := {"poti": "פוטי", "matos": "מטוס", "tziki": "ציקי"}
## names written on the map once the place was visited (an id in GameState.rooms_visited):
## id -> [centre on the map, text]. In each building row the left building has the flats and the
## building facing it has the game (or riddle) of the flat on the same floor.
## Green row: bottom floor = left door, middle = middle door, top = right door. Blue row: not decided yet.
const MAP_LABELS := {
	"sali": [Vector2(500, 154), "תו ומלי"],
	"515": [Vector2(500, 98), "515"],
	"biran": [Vector2(500, 46), "בירן ומאקו"],
	"game_laundry": [Vector2(713, 154), "כדורסל"],
	"game_catch": [Vector2(713, 46), "תפיסת חפצים"],
	"club": [Vector2(1500, 402), "מועדון קרב"],
	"server": [Vector2(1555, 158), "חפירה"],
	"tunnel": [Vector2(1578, 536), "מעבר\nתת קרקעי"],
	"booth": [Vector2(96, 128), "הבוטקה"],
}
## scenes that mark a place as visited when they open (taliRoom and ShiranRoom mark themselves)
const VISIT_SCENES := {
	"res://Scenes/yard/room515.tscn": "515",
	"res://Scenes/rooms/games/basketball/basketball.tscn": "game_laundry",
	"res://Scenes/rooms/games/catch/catch_game.tscn": "game_catch",
	"res://Scenes/rooms/games/fight/battle_scene.tscn": "club",
	"res://Scenes/yard/gate.tscn": "booth",
}
## map labels that are games: label id -> key in GameState.mini_games_results[<character>].
## The name turns green once the walking character finished the game successfully
## ("completed" or "won"); a game that was only started is written in black.
const GAME_LABELS := {"game_laundry": "basketball", "game_catch": "catch-game", "club": "fight"}
const GAME_DONE_COLOR := Color(0.1, 0.5, 0.12)
const GAME_OPEN_COLOR := Color(0, 0, 0)
## the bag: 16 squares (2 rows of 8), inner rectangles in map pixels, filled in GameState.inventory order.
## The bag fills from the right (top row first). Each item has a copy sized for a square in Assets/items/bag/<name>.png.
const BAG_COLS := [[71, 169], [186, 281], [296, 388], [403, 492], [508, 595], [610, 699], [713, 799], [813, 904]]
const BAG_ROWS := [[724, 802], [816, 895]]
const BAG_ICON_DIR := "res://Assets/items/bag/%s.png"
const BAG_PADDING := 4.0
## F3 (test key, while the map is open): put all the catch-game items in the bag / take them out
const TEST_ITEMS := ["rizla", "bang", "pin1", "ashtray", "bottle"]
## the three lines of the "game details" box (left, baseline y)
const DETAIL_LINES := [Vector2(985, 716), Vector2(985, 765), Vector2(985, 814)]
const DETAIL_WIDTH := 610.0
const TEXT_COLOR := Color(0.29, 0.18, 0.08)

var _sheet: Control
var _highlight: Node2D
var _details: Array[Label] = []
var _tween: Tween
var _roof_labels := {}
var _bag_slots: Array[TextureRect] = []     ## room id -> Label
var _scene: Node = null


func _ready() -> void:
	layer = 60
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	_build()


func _build() -> void:
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.75)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(dim)

	_sheet = Control.new()
	_sheet.size = MAP_SIZE
	_sheet.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_sheet)

	var bw := TextureRect.new()
	bw.texture = load(MAP_BW)
	bw.size = MAP_SIZE
	_sheet.add_child(bw)

	_highlight = Node2D.new()
	_sheet.add_child(_highlight)

	for p in DETAIL_LINES:
		var l := Label.new()
		l.position = p
		l.size = Vector2(DETAIL_WIDTH, 44)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		l.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
		l.add_theme_font_size_override("font_size", 28)
		l.add_theme_color_override("font_color", TEXT_COLOR)
		_sheet.add_child(l)
		_details.append(l)

	for id in MAP_LABELS:
		var r: Array = MAP_LABELS[id]
		var l := Label.new()
		l.text = r[1]
		l.size = Vector2(120, 26 * (r[1].count("\n") + 1))
		l.position = r[0] - l.size / 2.0
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.add_theme_font_size_override("font_size", 16)
		l.add_theme_color_override("font_color", TEXT_COLOR)
		l.add_theme_color_override("font_outline_color", Color(0.98, 0.93, 0.8))
		l.add_theme_constant_override("outline_size", 6)
		l.visible = false
		_sheet.add_child(l)
		_roof_labels[id] = l

	for row in BAG_ROWS:
		for ci in range(BAG_COLS.size() - 1, -1, -1):   # right to left, like the Hebrew title
			var col: Array = BAG_COLS[ci]
			var t := TextureRect.new()
			t.position = Vector2(col[0], row[0]) + Vector2(BAG_PADDING, BAG_PADDING)
			t.size = Vector2(col[1] - col[0], row[1] - row[0]) - Vector2(BAG_PADDING, BAG_PADDING) * 2.0
			t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			t.mouse_filter = Control.MOUSE_FILTER_IGNORE
			_sheet.add_child(t)
			_bag_slots.append(t)

	_make_close_button()

	get_viewport().size_changed.connect(_fit_to_screen)
	_fit_to_screen()


## round X at the map's top-left corner (Hebrew screens close on the left)
func _make_close_button() -> void:
	var b := Button.new()
	b.name = "Close"
	b.text = "X"
	b.tooltip_text = "סגירה (M / Esc)"
	b.size = Vector2(52, 52)
	b.position = Vector2(6, 6)
	b.focus_mode = Control.FOCUS_NONE
	b.add_theme_font_size_override("font_size", 28)
	for state in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(state, TEXT_COLOR)
	for state in ["normal", "hover", "pressed"]:
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(0.98, 0.93, 0.8) if state == "normal" else Color(1.0, 0.86, 0.55)
		sb.border_color = TEXT_COLOR
		sb.set_border_width_all(4)
		sb.set_corner_radius_all(26)
		b.add_theme_stylebox_override(state, sb)
	b.pressed.connect(close)
	_sheet.add_child(b)


func _fit_to_screen() -> void:
	var screen := get_viewport().get_visible_rect().size
	var k := minf(screen.x / MAP_SIZE.x, screen.y / MAP_SIZE.y)
	_sheet.scale = Vector2(k, k)
	_sheet.position = (screen - MAP_SIZE * k) / 2.0


func _input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo):
		return
	if event.keycode not in [KEY_TAB, KEY_M, KEY_ESCAPE, KEY_F3]:
		return
	if SettingsMenu.visible:
		return
	if event.keycode == KEY_F3:
		if not visible:
			return
		for n in TEST_ITEMS:
			if GameState.inventory.has(n):
				GameState.inventory.erase(n)
			else:
				GameState.inventory.append(n)
		_fill_bag()
		get_viewport().set_input_as_handled()
		return
	if visible:
		close()
	else:
		# Esc opens the settings window (SettingsMenu), not the map
		if event.keycode == KEY_ESCAPE:
			return
		var scene := get_tree().current_scene
		if scene == null or not PLACES.has(scene.scene_file_path):
			return
		open()
	get_viewport().set_input_as_handled()


func _character_id() -> String:
	var id: String = GameState.selected_name_eng
	return id if NAMES.has(id) else "matos"


func _process(_delta: float) -> void:
	var scene := get_tree().current_scene
	if scene == _scene:
		return
	_scene = scene
	if scene and VISIT_SCENES.has(scene.scene_file_path):
		GameState.rooms_visited[VISIT_SCENES[scene.scene_file_path]] = true


func open() -> void:
	var id_char := _character_id()
	var results: Dictionary = GameState.mini_games_results.get(id_char, {})
	for id in _roof_labels:
		var l: Label = _roof_labels[id]
		l.visible = GameState.rooms_visited.has(id)
		if GAME_LABELS.has(id):
			var data = results.get(GAME_LABELS[id], {})
			var done: bool = typeof(data) == TYPE_DICTIONARY and (data.get("completed", false) or data.get("won", false))
			l.add_theme_color_override("font_color", GAME_DONE_COLOR if done else GAME_OPEN_COLOR)
	var path := get_tree().current_scene.scene_file_path
	var place: Array = PLACES[path]
	_show_area(place[0])
	var id: String = GameState.selected_name_eng
	if not NAMES.has(id):
		id = "matos"
	_details[0].text = "דמות: %s" % NAMES[id]
	_details[1].text = "מקום: %s" % place[1]
	_details[2].text = "משימות: %d מתוך %d" % [HUD.count_completed_games(), HUD.TOTAL_GAMES]
	_fill_bag()
	visible = true
	get_tree().paused = true


func _fill_bag() -> void:
	for i in _bag_slots.size():
		var tex: Texture2D = null
		if i < GameState.inventory.size():
			var path := BAG_ICON_DIR % GameState.inventory[i]
			if ResourceLoader.exists(path):
				tex = load(path)
		_bag_slots[i].texture = tex


func close() -> void:
	visible = false
	get_tree().paused = false


## colour only the given area: textured polygons that take their colour from map-color.png
func _show_area(area: String) -> void:
	for c in _highlight.get_children():
		c.queue_free()
	var color_tex: Texture2D = load(MAP_COLOR)
	for r: Rect2 in AREAS[area]:
		var poly := Polygon2D.new()
		poly.texture = color_tex
		poly.polygon = PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)])
		poly.uv = poly.polygon
		_highlight.add_child(poly)
	if _tween:
		_tween.kill()
	_highlight.modulate.a = 0.0
	_tween = create_tween().set_loops()
	_tween.tween_property(_highlight, "modulate:a", 1.0, 0.6)
	_tween.tween_interval(1.6)
	_tween.tween_property(_highlight, "modulate:a", 0.55, 0.8)
	_tween.tween_property(_highlight, "modulate:a", 1.0, 0.8)
