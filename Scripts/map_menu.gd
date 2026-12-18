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
## the three lines of the "game details" box (left, baseline y)
const DETAIL_LINES := [Vector2(985, 716), Vector2(985, 765), Vector2(985, 814)]
const DETAIL_WIDTH := 610.0
const TEXT_COLOR := Color(0.29, 0.18, 0.08)

var _sheet: Control
var _highlight: Node2D
var _details: Array[Label] = []
var _tween: Tween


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

	get_viewport().size_changed.connect(_fit_to_screen)
	_fit_to_screen()


func _fit_to_screen() -> void:
	var screen := get_viewport().get_visible_rect().size
	var k := minf(screen.x / MAP_SIZE.x, screen.y / MAP_SIZE.y)
	_sheet.scale = Vector2(k, k)
	_sheet.position = (screen - MAP_SIZE * k) / 2.0


func _input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo):
		return
	if event.keycode not in [KEY_TAB, KEY_M, KEY_ESCAPE]:
		return
	if visible:
		close()
	else:
		var scene := get_tree().current_scene
		if scene == null or not PLACES.has(scene.scene_file_path):
			return
		open()
	get_viewport().set_input_as_handled()


func open() -> void:
	var path := get_tree().current_scene.scene_file_path
	var place: Array = PLACES[path]
	_show_area(place[0])
	var id: String = GameState.selected_name_eng
	if not NAMES.has(id):
		id = "matos"
	_details[0].text = "דמות: %s" % NAMES[id]
	_details[1].text = "מקום: %s" % place[1]
	_details[2].text = "משימות: %d מתוך %d" % [HUD.count_completed_games(), HUD.TOTAL_GAMES]
	visible = true
	get_tree().paused = true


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
