extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ShiranRoom.set_dialogue("res://Assets/rooms/dialogs/shiran_room.json", "start")
	GameState.rooms_visited["biran"] = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
