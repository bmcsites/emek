extends Node

var selected_character: Variant = null
var selected_name: String = ""
var selected_name_eng: String = ""
var puzzles_completed := 0
var selected_image_path := ""
var mini_games_results := {}
var rooms_visited: = {}

var inventory: Array[String] = []
## Hebrew names of the items (picture for the bag: Assets/items/bag/<id>.png)
const ITEM_NAMES := {
	"rizla": "ריזלה",
	"bang": "באנג",
	"pin1": "פין 1",
	"ashtray": "מאפרה",
	"bottle": "בקבוק",
}
## what each mini-game gives when it is won (key in mini_games_results -> item ids)
const GAME_REWARDS := {
	"catch-game": ["rizla"],
}

var last_known_position: Vector3 = Vector3.ZERO

func _unhandled_input(event):
	if event.is_action_pressed("exit"):
		_on_exit_pressed()

func add_item(item_name: String) -> void:
	if not inventory.has(item_name):
		inventory.append(item_name)
		print("נוסף לפריטים: ", item_name)
	else:
		print("הפריט כבר קיים: ", item_name)


## gives the rewards of a won mini-game; returns the items that were new
func give_game_rewards(game_name: String) -> Array[String]:
	var got: Array[String] = []
	for item in GAME_REWARDS.get(game_name, []):
		if not inventory.has(item):
			add_item(item)
			got.append(item)
	return got


func has_item(item_name: String) -> bool:
	return inventory.has(item_name)

func save_game()-> void:
	pass

func _on_exit_pressed():
	get_tree().quit()
