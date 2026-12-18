extends CanvasLayer
## The character HUD (autoload "HUD", scene res://Scenes/UIOverlay.tscn), top-right corner:
## the walking character's picture and name, and how many mini-games it has completed.
## Shown only on the outside screens (the same list as the outside music); hidden in the rooms,
## menus and mini-games. The fight has its own HUD.
## Top-left, opposite the character: buttons for the map, settings and saving.

const TOTAL_GAMES := 15
const NAMES := {"poti": "פוטי", "matos": "מטוס", "tziki": "ציקי"}

@onready var panel: TextureRect = $Panel
@onready var name_label: Label = $Panel/name_label
@onready var puzzles_label: Label = $Panel/puzzles_label

var _scene: Node = null
var _character := ""
var _count := -1
var _toast: Label

const BUTTONS := [["map", "מפה (M)"], ["settings", "הגדרות (Esc)"], ["save", "שמירה"]]
const ICONS := "res://Assets/ui/icons/%s.png"
const BUTTON_SIZE := Vector2(80, 80)


func _ready() -> void:
	visible = false
	_make_buttons()


func _make_buttons() -> void:
	var row := HBoxContainer.new()
	row.name = "Buttons"
	row.position = Vector2(24, 16)
	row.add_theme_constant_override("separation", 10)
	add_child(row)
	for b in BUTTONS:
		var btn := TextureButton.new()
		btn.name = b[0]
		btn.texture_normal = load(ICONS % b[0])
		btn.ignore_texture_size = true
		btn.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
		btn.custom_minimum_size = BUTTON_SIZE
		btn.tooltip_text = b[1]
		# no keyboard focus: Space/Enter must stay the jump, not press the last clicked button
		btn.focus_mode = Control.FOCUS_NONE
		btn.pivot_offset = BUTTON_SIZE / 2.0
		btn.mouse_entered.connect(func(): btn.scale = Vector2(1.08, 1.08); btn.modulate = Color(1.15, 1.15, 1.15))
		btn.mouse_exited.connect(func(): btn.scale = Vector2.ONE; btn.modulate = Color.WHITE)
		btn.pressed.connect(_on_button.bind(b[0]))
		row.add_child(btn)
	_toast = Label.new()
	_toast.position = Vector2(28, 104)
	_toast.add_theme_font_size_override("font_size", 22)
	_toast.add_theme_color_override("font_color", Color(1, 0.97, 0.88))
	_toast.add_theme_color_override("font_outline_color", Color(0.25, 0.15, 0.07))
	_toast.add_theme_constant_override("outline_size", 6)
	_toast.modulate.a = 0.0
	add_child(_toast)


func _on_button(id: String) -> void:
	match id:
		"map":
			MapMenu.open()
		"settings":
			SettingsMenu.open()
		"save":
			_show_toast("המשחק נשמר" if GameState.save_game() else "השמירה נכשלה")


func show_toast(text: String) -> void:
	_show_toast(text)


func _show_toast(text: String) -> void:
	_toast.text = text
	var tw := create_tween()
	tw.tween_property(_toast, "modulate:a", 1.0, 0.15)
	tw.tween_interval(1.6)
	tw.tween_property(_toast, "modulate:a", 0.0, 0.4)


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
