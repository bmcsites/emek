extends CanvasLayer

@onready var tab_map: TextureButton = $LayoutContainer/TopBar/TabMap
@onready var tab_dialog: TextureButton = $LayoutContainer/TopBar/TabDialog
@onready var tab_hidden_map: TextureButton = $LayoutContainer/TopBar/TabHiddenMap
@onready var tab_inventory: TextureButton = $LayoutContainer/TopBar/TabInventory
@onready var save_button: TextureButton = $RightSideButtons/TopRight/SaveButton
@onready var exit_button: TextureButton = $RightSideButtons/TopRight/ExitButton
@onready var tab_content_area: Control = $TabContentArea

func _ready():
	hide()  # מוסתר כברירת מחדל
	_connect_buttons()

func show_tab_map():
	show()
	_on_tab_map()
	
func _connect_buttons():
	tab_map.pressed.connect(_on_tab_map)
	tab_dialog.pressed.connect(_on_tab_dialog)
	tab_hidden_map.pressed.connect(_on_tab_hidden_map)
	tab_inventory.pressed.connect(_on_tab_inventory)
	save_button.pressed.connect(_on_save_pressed)
	exit_button.pressed.connect(_on_exit_pressed)

func _on_tab_map():
	_load_tab("res://Scenes/menu/tab_map.tscn")

func _on_tab_dialog():
	_load_tab("res://Scenes/menu/tab_dialog_history.tscn")

func _on_tab_hidden_map():
	_load_tab("res://Scenes/menu/tab_hidden_map.tscn")

func _on_tab_inventory():
	_load_tab("res://Scenes/menu/tab_inventory.tscn")

func _on_save_pressed():
	GameState.save_game()
	print("💾 שמירה בוצעה")

func _on_exit_pressed():
	get_tree().quit()

func _load_tab(scene_path: String):
	free_children(tab_content_area)
	var tab_scene = load(scene_path).instantiate()
	tab_content_area.add_child(tab_scene)

func free_children(target: Node):
	for child in target.get_children():
		child.queue_free()
