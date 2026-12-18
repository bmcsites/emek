extends Node2D

@onready var cloth_scene = preload("res://Scenes/rooms/games/basketball/cloth_ball.tscn")
@onready var aim_line = $AimLine
@onready var thrower = $Thrower
@onready var laundry_basket: Area2D = $LaundryBasket/Area2D
@onready var score_label = $CanvasLayer/VBoxContainer/ScoreLabel
@onready var throws_label = $CanvasLayer/VBoxContainer/ThrowsLabel
@onready var power_bar = $CanvasLayer/PowerBar
@onready var ui_overlay = $UIOverlay

var current_ball: RigidBody2D = null
var throws_left := 30
var character = GameState.selected_name_eng
var game_name = 'basketball'
var score = 0

func _ready():
	ui_overlay.visible = false
	laundry_basket.connect("basket_scored", _on_basket_scored)
	spawn_cloth()
	
func _on_basket_scored():
	score += 1
	update_ui()

	if throws_left > 0:
		await get_tree().create_timer(0.5).timeout
		spawn_cloth()
	else:
		save_mini_game_result()

func save_mini_game_result() -> void:
	# אם אין רשומה לדמות הזאת בכלל, ניצור מילון חדש
	if not GameState.mini_games_results.has(character):
		GameState.mini_games_results[character] = {}
	
	# אם אין מילון למשחק הספציפי, ניצור גם אותו
	if not GameState.mini_games_results[character].has(game_name):
		GameState.mini_games_results[character][game_name] = {}
	
	# עכשיו אפשר לשמור בוודאות
	GameState.mini_games_results[character][game_name]["score"] = score
	GameState.mini_games_results[character][game_name]["completed"] = score >= 10


func _process(delta):
	if Input.is_action_just_pressed("ui_cancel"):
		_on_exit_pressed()

	if current_ball:
		# הצגת קו כוונת
		if Input.is_action_pressed("ui_accept"):
			var start = current_ball.global_position
			var end = get_global_mouse_position()
			aim_line.points = [start, end]
			power_bar.value = current_ball.force
			power_bar.visible = true
		else:
			aim_line.points = []
			power_bar.visible = false

		# התחלת טעינה
		if Input.is_action_just_pressed("ui_accept"):
			current_ball.visible = false
			current_ball.start_charging()
			thrower.play_idle()  # מעבר למצב מוכנות

		# שחרור זריקה
		elif Input.is_action_just_released("ui_accept"):
			current_ball.visible = true
			current_ball.launch()
			thrower.play_throw()  # מעבר לאנימציית זריקה
			current_ball = null
			throws_left -= 1
			update_ui()

			if throws_left > 0:
				await get_tree().create_timer(0.5).timeout
				spawn_cloth()
			else:
				save_mini_game_result()
				show_end_game_ui()


func spawn_cloth():
	current_ball = cloth_scene.instantiate()
	add_child(current_ball)
	current_ball.position = thrower.get_throw_position()
	current_ball.visible = false

func update_ui():
	score_label.text = "✅ נקודות: %d" % score
	throws_label.text = "🏀 זריקות שנותרו: %d" % throws_left

func show_end_game_ui():
	ui_overlay.visible = true
	if score >= 10:
		ui_overlay.get_node("MessageLabel").text = "ניצחת! כל הכבוד 🎉"
	else:
		ui_overlay.get_node("MessageLabel").text = "נסה שוב 😞"

func _on_exit_pressed():
	get_tree().quit()


func _on_retry_button_pressed() -> void:
	get_tree().reload_current_scene()
	ui_overlay.visible = false

## The laundry game is played in Tav and Mali's apartment (taliRoom), the left-hand door of
## building row 1; leaving puts the player back on the path in front of that door.
func _on_exit_button_pressed() -> void:
	load("res://Scripts/yard/yard_screen.gd").next_spawn = "from_tali"
	get_tree().change_scene_to_file("res://Scenes/yard/building_row_1.tscn")
