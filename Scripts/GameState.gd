extends Node

var selected_character: Variant = null
var selected_name: String = ""
var selected_name_eng: String = ""
var puzzles_completed := 0
var selected_image_path := ""
var mini_games_results := {}
var rooms_visited: = {}

## the main characters' names, the one place they are written: every screen reads them from here
## (character select, HUD, map, fight HUD, Akura). Dialog JSON "requires_character" must match these.
const CHARACTER_NAMES := {"poti": "פוטי", "matos": "מטוס", "tziki": "ציקי"}


## Hebrew name of a character id ("" if unknown)
func character_name(id: String) -> String:
	return CHARACTER_NAMES.get(id, "")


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

const SAVE_PATH := "user://save.json"
## set by load_game(): where the player stands when the saved screen opens (INF = use the spawn)
var load_position := Vector2.INF


## clears the progress (a new game from the start screen)
func new_game() -> void:
	mini_games_results = {}
	rooms_visited = {}
	inventory.clear()
	puzzles_completed = 0
	load_position = Vector2.INF


func has_save() -> bool:
	return FileAccess.file_exists(SAVE_PATH)


## saves the progress and where the player is now (outside screens only)
func save_game() -> bool:
	var scene := get_tree().current_scene
	var data := {
		"version": 1,
		"saved_at": Time.get_datetime_string_from_system(false, true),
		"selected_name": selected_name,
		"selected_name_eng": selected_name_eng,
		"mini_games_results": mini_games_results,
		"rooms_visited": rooms_visited,
		"inventory": inventory,
		"scene": scene.scene_file_path if scene else "",
		"position": [0.0, 0.0],
	}
	var player := scene.get_node_or_null("Player") if scene else null
	if player is Node2D:
		data["position"] = [player.position.x, player.position.y]
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(JSON.stringify(data, "\t"))
	return true


## reads the save and opens the saved screen; false if there is no usable save
func load_game() -> bool:
	if not has_save():
		return false
	var data = JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
	if typeof(data) != TYPE_DICTIONARY:
		return false
	var scene_path: String = data.get("scene", "")
	if scene_path == "" or not ResourceLoader.exists(scene_path):
		return false
	selected_name = data.get("selected_name", "")
	selected_name_eng = data.get("selected_name_eng", "")
	mini_games_results = data.get("mini_games_results", {})
	rooms_visited = data.get("rooms_visited", {})
	inventory.assign(data.get("inventory", []))
	var pos: Array = data.get("position", [])
	load_position = Vector2(pos[0], pos[1]) if pos.size() == 2 else Vector2.INF
	get_tree().paused = false
	get_tree().change_scene_to_file(scene_path)
	return true

func _on_exit_pressed():
	get_tree().quit()
