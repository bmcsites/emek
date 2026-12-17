extends Area3D

@export var target_scene_path := "res://Scenes/main.tscn"

var player_in_area := false
@onready var label_node: Label3D = $Door_A2/Label3D

func _ready():
	label_node.visible = false

func _process(delta):
	if player_in_area and Input.is_action_just_pressed("interact"):
		print("Changing scene to: " + target_scene_path)
		get_tree().change_scene_to_file(target_scene_path)

func _on_body_entered(body):
	if body.name == "Player": # זה השם של השחקן
		print("Player entered door area")
		player_in_area = true
		label_node.visible = true

func _on_body_exited(body):
	if body.name == "Player":
		print("Player exited door area")
		player_in_area = false
		label_node.visible = false
