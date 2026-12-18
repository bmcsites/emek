extends Node2D
## One yard screen: a background picture (2560x1440) and the areas the player may walk on.
## Points are in background pixels. Press F1 to show/hide the walk areas and exits.
##
## Exits: when the player's feet enter exits[i], the game moves to exit_targets[i]:
##   "<screen>|<spawn>"           e.g. "gate|from_cort"
##   "<screen>|<spawn>|<return>"  also remembers <return> as the spawn to use when coming back
##   "<screen>|@return"           use the remembered spawn (falls back to the first spawn of that screen)
## <screen> is a scene name in res://Scenes/yard/, or a full "res://..." path for a non-yard scene (e.g. a mini-game). Spawn points are Marker2D children of "Spawns";
## A marker named "start_<character id>" is used when the screen opens with no spawn (game start).
## a marker's metadata "facing" (1 or -1) sets which way the player looks on arrival.

const SCREEN_DIR := "res://Scenes/yard/%s.tscn"
const FADE_TIME := 0.25

@export var walk_polygons: Array[PackedVector2Array] = []
@export var exits: Array[Rect2] = []
@export var exit_targets: Array[String] = []
@export var show_walk_area := false

static var next_spawn := ""       ## spawn to use when the next screen opens
static var return_spawn := ""     ## spawn for a later "@return" exit

@onready var player = $Player
var _leaving := false
var _fade: ColorRect


func _ready() -> void:
	player.walk_area = walk_polygons
	if OS.get_environment("YARD_DEBUG") == "1":
		show_walk_area = true
	_place_player()
	# אאאקורה walks around the outside screens (not inside rooms)
	if scene_file_path in OutsideMusic.OUTSIDE_SCENES:
		AkuraNpc.spawn(self, player, walk_polygons)
	_make_fade()
	queue_redraw()


func _place_player() -> void:
	if GameState.load_position != Vector2.INF:
		# opened from a saved game: stand where the save was made
		player.position = GameState.load_position
		GameState.load_position = Vector2.INF
		next_spawn = ""
		return
	var spawns := get_node_or_null("Spawns")
	if spawns == null or spawns.get_child_count() == 0:
		return
	if next_spawn == "":
		# game start: each character wakes up in its own room ("start_<id>" marker)
		if spawns.has_node("start_" + player.character_id):
			next_spawn = "start_" + player.character_id
		else:
			return
	var m: Node2D = spawns.get_node_or_null(next_spawn)
	if m == null:
		m = spawns.get_child(0)
	next_spawn = ""
	player.position = m.position
	player._facing = int(m.get_meta("facing", 1))


func _make_fade() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 50
	add_child(layer)
	_fade = ColorRect.new()
	_fade.color = Color.BLACK
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(_fade)
	create_tween().tween_property(_fade, "modulate:a", 0.0, FADE_TIME).from(1.0)


func _process(_delta: float) -> void:
	if _leaving:
		return
	for i in mini(exits.size(), exit_targets.size()):
		if exits[i].has_point(player.position):
			_leave(exit_targets[i])
			return


func _leave(target: String) -> void:
	_leaving = true
	var parts := target.split("|")
	var spawn := parts[1] if parts.size() > 1 else ""
	if spawn == "@return":
		spawn = return_spawn
	if parts.size() > 2:
		return_spawn = parts[2]
	next_spawn = spawn
	player.set_process(false)
	var tw := create_tween()
	tw.tween_property(_fade, "modulate:a", 1.0, FADE_TIME)
	var path: String = parts[0] if parts[0].begins_with("res://") else SCREEN_DIR % parts[0]
	tw.tween_callback(func(): get_tree().change_scene_to_file(path))


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F1:
		show_walk_area = not show_walk_area
		queue_redraw()


func _draw() -> void:
	if not show_walk_area:
		return
	for poly in walk_polygons:
		draw_colored_polygon(poly, Color(0.2, 1.0, 0.3, 0.30))
		var closed := poly.duplicate()
		closed.append(poly[0])
		draw_polyline(closed, Color(0.1, 0.8, 0.2, 0.9), 4.0)
	for r in exits:
		draw_rect(r, Color(1.0, 0.5, 0.0, 0.45))
		draw_rect(r, Color(1.0, 0.4, 0.0, 0.95), false, 4.0)
	var spawns := get_node_or_null("Spawns")
	if spawns:
		for m in spawns.get_children():
			draw_circle(m.position, 14.0, Color(0.2, 0.5, 1.0, 0.9))
