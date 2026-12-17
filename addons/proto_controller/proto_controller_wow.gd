extends CharacterBody3D

@onready var head = $Head
@onready var camera = $Head/Camera3D
@onready var collider: CollisionShape3D = $Collider
@onready var spawn_point: Node3D = $CharacterSpawn
@onready var OverlayMenu: CanvasLayer

@export var can_move : bool = true
@export var has_gravity : bool = true
@export var can_jump : bool = true
@export var look_speed : float = 0.002
@export var base_speed : float = 7.0
@export var jump_velocity : float = 4.5
@export var input_left : String = "ui_left"
@export var input_right : String = "ui_right"
@export var input_forward : String = "ui_up"
@export var input_back : String = "ui_down"
@export var input_jump : String = "ui_accept"

var is_rotating_with_mouse := false
var is_look_only := false
var is_resetting_head := false
var is_dancing := false
var reset_speed := 10.0

var anim_player: AnimationPlayer = null

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	print(GameState.selected_character)
	print(GameState.selected_name)
	if get_tree().current_scene.name == "main":
		OverlayMenu = get_tree().get_current_scene().get_node("OverlayMenu")

	# Load selected character
	var char_scene_path = "res://Scenes/characters/" + GameState.selected_name_eng + "_ready.tscn"
	var char_scene = load(char_scene_path)
	var char_instance = char_scene.instantiate()
	spawn_point.add_child(char_instance)

	# Find AnimationPlayer inside loaded character
	anim_player = char_instance.get_node("AnimationPlayer")

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			is_rotating_with_mouse = event.pressed
		if event.button_index == MOUSE_BUTTON_LEFT:
			is_look_only = event.pressed
			if not event.pressed:
				is_resetting_head = true

	if event is InputEventMouseMotion:
		if is_rotating_with_mouse:
			rotate_y(-event.relative.x * look_speed)
			head.rotate_x(-event.relative.y * look_speed)
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		elif is_look_only:
			head.rotate_y(-event.relative.x * look_speed)
			head.rotate_x(-event.relative.y * look_speed)
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(90))

	if event is InputEventKey and event.pressed:
				# שמירה על המיקום בעת לחיצת TAB
		if event.keycode == KEY_TAB or event.keycode == KEY_ESCAPE:
			if OverlayMenu:
				if OverlayMenu.visible:
					OverlayMenu.hide()
				else:
					GameState.last_known_position = global_transform.origin
					print("Saved player position:", GameState.last_known_position)
					OverlayMenu.show_tab_map()

		if event.keycode == KEY_O:
			is_dancing = not is_dancing
			if is_dancing:
				play_anim("dance")
			else:
				anim_player.stop()
				anim_player.seek(0.0, true)
		elif event.keycode in [KEY_W, KEY_A, KEY_S, KEY_D, KEY_SPACE]:
			if is_dancing:
				is_dancing = false
				anim_player.stop()
				anim_player.seek(0.0, true)

func _physics_process(delta: float) -> void:
	if is_dancing:
		velocity = Vector3.ZERO
		return

	var input_dir = Vector3.ZERO
	var moving_forward = Input.is_action_pressed(input_forward)
	var moving_back = Input.is_action_pressed(input_back)

	if moving_forward:
		input_dir -= transform.basis.z
	if moving_back:
		input_dir += transform.basis.z

	if Input.is_action_pressed(input_left):
		rotate_y(look_speed * 10)
	if Input.is_action_pressed(input_right):
		rotate_y(-look_speed * 10)

	input_dir.y = 0
	input_dir = input_dir.normalized()

	if can_move:
		velocity.x = input_dir.x * base_speed
		velocity.z = input_dir.z * base_speed

	if has_gravity:
		if not is_on_floor():
			velocity.y -= 9.8 * delta
			anim_player.stop()
		else:
			if Input.is_action_just_pressed(input_jump) and can_jump:
				velocity.y = jump_velocity
				anim_player.stop()
				anim_player.seek(0.0, true)

	move_and_slide()

	if is_on_floor():
		if Input.is_action_pressed(input_back):
			play_anim("run", -1.0)
		elif input_dir.length() > 0.01:
			play_anim("run", 1.0)
		else:
			anim_player.stop()
			anim_player.seek(0.0, true)

	if is_resetting_head:
		var current_rot = head.rotation
		var target_rot = Vector3(current_rot.x, 0, 0)
		head.rotation = head.rotation.lerp(target_rot, reset_speed * delta)
		if abs(head.rotation.y) < 0.01:
			head.rotation.y = 0
			is_resetting_head = false

func play_anim(name: String, speed: float = 1.0) -> void:
	if anim_player and anim_player.current_animation != name:
		anim_player.play(name)
		anim_player.speed_scale = speed
