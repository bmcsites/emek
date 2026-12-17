extends Node2D
## One yard screen: a background picture (2560x1440) and the areas the player may walk on.
## Points are in background pixels. Press F1 to show/hide the walk areas.

@export var walk_polygons: Array[PackedVector2Array] = []
@export var show_walk_area := false

@onready var player = $Player


func _ready() -> void:
	player.walk_area = walk_polygons
	if OS.get_environment("YARD_DEBUG") == "1":
		show_walk_area = true
	queue_redraw()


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
