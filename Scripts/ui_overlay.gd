extends CanvasLayer
## The character HUD (autoload "HUD", scene res://Scenes/UIOverlay.tscn), top-right corner:
## the walking character's picture and name, and how many mini-games it has completed.
## Shown only on the outside screens (the same list as the outside music); hidden in the rooms,
## menus and mini-games. The fight has its own HUD.

const TOTAL_GAMES := 15
const NAMES := {"poti": "פוטי", "matos": "מטוס", "tziki": "ציקי"}

@onready var panel: TextureRect = $Panel
@onready var name_label: Label = $Panel/name_label
@onready var puzzles_label: Label = $Panel/puzzles_label

var _scene: Node = null
var _character := ""
var _count := -1


func _ready() -> void:
	visible = false


func _process(_delta: float) -> void:
	var scene := get_tree().current_scene
	if scene != _scene:
		_scene = scene
		var path := scene.scene_file_path if scene else ""
		visible = path in OutsideMusic.OUTSIDE_SCENES
	if not visible:
		return
	# F2 or a finished mini-game changes what is shown
	var id: String = GameState.selected_name_eng
	if not NAMES.has(id):
		id = "matos"
	if id != _character:
		_character = id
		panel.texture = load("res://Assets/hud/%s_hud.png" % id)
		name_label.text = NAMES[id]
		_count = -1
	var count := count_completed_games()
	if count != _count:
		_count = count
		puzzles_label.text = "משימות: %d מתוך %d" % [count, TOTAL_GAMES]


## mini-games the character finished: "completed" (catch, laundry) or "won" (fight)
func count_completed_games() -> int:
	var results: Dictionary = GameState.mini_games_results.get(_character, {})
	var count := 0
	for game_name in results:
		var data = results[game_name]
		if typeof(data) == TYPE_DICTIONARY and (data.get("completed", false) or data.get("won", false)):
			count += 1
	return count
