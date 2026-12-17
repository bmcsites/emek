extends Node2D

@onready var marker: Sprite2D = $PlayerMarker
@onready var map_texture: TextureRect = $TextureRect
@onready var names_layer: Node2D = $AreaNames

# גודל המפה (התמונה בתוך TextureRect)
const MAP_SIZE := Vector2(1400, 699)

# גבולות תלת-ממדיים מתוך המידע שלך (x, z) בלבד
const WORLD_MIN := Vector2(-6.15, -11.68)
const WORLD_MAX := Vector2(4.57, 10.45)

func _ready():
	update_marker_position()
	update_labels()

func _process(_delta):
	update_marker_position()

func update_marker_position():
	if "last_known_position" not in GameState:
		return
		
	var world_pos: Vector3 = GameState.last_known_position
	var world_2d := Vector2(world_pos.x, world_pos.z)
	
	# נורמליזציה בין 0 ל־1
	var normalized := (world_2d - WORLD_MIN) / (WORLD_MAX - WORLD_MIN)
	normalized = normalized.clamp(Vector2.ZERO, Vector2.ONE)
	
	# מיפוי עם סיבוב של 90 מעלות
	var map_pos := Vector2(
		normalized.y * MAP_SIZE.x,        # משתמשים ב-Y במקום X
		(1.0 - normalized.x) * MAP_SIZE.y  # משתמשים ב-(1-X) במקום Y
	)
	
	# עדכון מיקום הסמן
	marker.position = map_pos - marker.texture.get_size() * marker.scale * 0.5

func update_labels():
	for label_node in names_layer.get_children():
		label_node.visible = false  # מסתיר כברירת מחדל
		var room_id = label_node.name
		if GameState.rooms_visited.has(room_id):
			label_node.visible = true
