extends CanvasLayer
## Settings window (autoload "SettingsMenu"), opened by the settings button next to the HUD.
## While it is open the game is paused. Buttons: keep playing, save, back to the start screen,
## close the game. Esc opens it (outside screens) and closes it. Built in code, in the colours of the HUD icons.

const START_SCENE := "res://Scenes/start.tscn"
const CREAM := Color(0.98, 0.91, 0.76)
const GREEN := Color(0.45, 0.62, 0.12)
const GREEN_HOVER := Color(0.52, 0.7, 0.16)
const YELLOW := Color(0.98, 0.78, 0.2)
const INK := Color(0.1, 0.08, 0.05)

var _status: Label
var _first_button: Button


func _ready() -> void:
	layer = 65
	process_mode = Node.PROCESS_MODE_ALWAYS
	visible = false
	_build()


func _build() -> void:
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.55)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var panel := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = CREAM
	sb.border_color = YELLOW
	sb.set_border_width_all(10)
	sb.set_corner_radius_all(26)
	sb.shadow_color = Color(0, 0, 0, 0.35)
	sb.shadow_size = 14
	sb.set_content_margin_all(44)
	sb.expand_margin_left = 4
	panel.add_theme_stylebox_override("panel", sb)
	center.add_child(panel)

	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 18)
	box.custom_minimum_size = Vector2(520, 0)
	panel.add_child(box)

	var title := Label.new()
	title.text = "הגדרות"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 56)
	title.add_theme_color_override("font_color", INK)
	box.add_child(title)

	var paused := Label.new()
	paused.text = "המשחק עצור"
	paused.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	paused.add_theme_font_size_override("font_size", 26)
	paused.add_theme_color_override("font_color", Color(0.35, 0.28, 0.18))
	box.add_child(paused)

	box.add_child(_spacer(6))
	_first_button = _add_button(box, "המשך לשחק", close)
	_add_button(box, "שמירה", _on_save)
	_add_button(box, "למסך הראשי", _on_main_menu)
	_add_button(box, "סגירת המשחק", func(): get_tree().quit())

	_status = Label.new()
	_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_status.add_theme_font_size_override("font_size", 24)
	_status.add_theme_color_override("font_color", GREEN)
	_status.custom_minimum_size = Vector2(0, 34)
	box.add_child(_status)


func _spacer(h: float) -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(0, h)
	return c


func _add_button(parent: Control, text: String, action: Callable) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(0, 78)
	b.add_theme_font_size_override("font_size", 34)
	b.add_theme_color_override("font_color", CREAM)
	b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_color_override("font_pressed_color", Color.WHITE)
	b.add_theme_color_override("font_focus_color", CREAM)
	b.add_theme_stylebox_override("normal", _button_box(GREEN))
	b.add_theme_stylebox_override("hover", _button_box(GREEN_HOVER))
	b.add_theme_stylebox_override("pressed", _button_box(GREEN.darkened(0.15)))
	b.add_theme_stylebox_override("focus", _button_box(GREEN_HOVER, YELLOW))
	b.pressed.connect(action)
	parent.add_child(b)
	return b


func _button_box(fill: Color, border := INK) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = fill
	s.border_color = border
	s.set_border_width_all(4)
	s.set_corner_radius_all(16)
	return s


func open() -> void:
	_status.text = ""
	visible = true
	get_tree().paused = true
	_first_button.grab_focus()


func close() -> void:
	visible = false
	get_tree().paused = false


func _on_save() -> void:
	_status.text = "המשחק נשמר" if GameState.save_game() else "השמירה נכשלה"


func _on_main_menu() -> void:
	close()
	get_tree().change_scene_to_file(START_SCENE)


## Esc: opens the window on the outside screens, and closes it again.
## While the map is open, Esc is left to the map (it closes it).
func _input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE):
		return
	if visible:
		close()
		get_viewport().set_input_as_handled()
	elif not MapMenu.visible and _on_outside_screen():
		open()
		get_viewport().set_input_as_handled()


func _on_outside_screen() -> bool:
	var scene := get_tree().current_scene
	return scene != null and scene.scene_file_path in OutsideMusic.OUTSIDE_SCENES
