extends CharacterBody2D
## The player in the catch game: walks left/right, jumps with Space/Enter.
## Uses the same drawings as the yard (Assets/characters/walk/<id>/walk_01.png ... and idle.png, facing right,
## mirrored for left), scaled to the height of the mini-game standing drawing; jumping shows the jump drawing.

@export var move_speed: float = 400.0
@export var jump_force: float = 600.0
@export var gravity: float = 1000.0
@export var walk_fps: float = 13.0     ## a full step cycle (8 frames) covers about as much ground as the legs

@onready var sprite: Sprite2D = $Sprite2D

var normal_texture: Texture2D     ## front-facing standing drawing (used when there are no walk drawings)
var jump_texture: Texture2D
var _walk_frames: Array[Texture2D] = []
var _idle_texture: Texture2D      ## standing sideways (walk/<id>/idle.png)
var _height := 358.0              ## character height on screen, from the standing drawing
var _feet := Vector2.ZERO         ## sprite position of the feet
var _facing := 1                  ## 1 = right, -1 = left
var _walk_t := 0.0


func _ready() -> void:
	load_player_sprites()


func load_player_sprites() -> void:
	var player_name: String = GameState.selected_name_eng
	if player_name == "":
		player_name = "matos"
	normal_texture = load("res://Assets/characters/mini-game/%s-mini-game.png" % player_name)
	jump_texture = load("res://Assets/characters/mini-game/%s-jumpi-mini-game.png" % player_name)
	if normal_texture == null:
		push_warning("no standing drawing for " + player_name)
		return
	# the scene places the (centred) standing drawing: keep its feet where they were and its height
	var used := normal_texture.get_image().get_used_rect()
	_height = used.size.y
	_feet = sprite.position + Vector2(0, used.end.y - normal_texture.get_height() / 2.0)
	sprite.centered = false
	sprite.position = _feet

	for i in range(1, 17):
		var p := "res://Assets/characters/walk/%s/walk_%02d.png" % [player_name, i]
		if not ResourceLoader.exists(p):
			break
		_walk_frames.append(load(p))
	var idle_path := "res://Assets/characters/walk/%s/idle.png" % player_name
	if ResourceLoader.exists(idle_path):
		_idle_texture = load(idle_path)
	_show_standing()


func _physics_process(delta: float) -> void:
	handle_input()
	apply_gravity()
	move_and_slide()
	_update_sprite(delta)


func handle_input() -> void:
	velocity.x = 0
	if Input.is_action_pressed("ui_right"):
		velocity.x = move_speed
		_facing = 1
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -move_speed
		_facing = -1

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = -jump_force
		$JumpSound.play()


func apply_gravity() -> void:
	if not is_on_floor():
		velocity.y += gravity * get_physics_process_delta_time()


func _update_sprite(delta: float) -> void:
	if normal_texture == null:
		return
	if not is_on_floor() and jump_texture:
		# the jump drawing faces left: mirror it when facing right
		_show(jump_texture, _facing > 0)
		_walk_t = 0.0
	elif absf(velocity.x) > 1.0 and not _walk_frames.is_empty():
		_walk_t += delta
		var i := int(_walk_t * walk_fps) % _walk_frames.size()
		_show(_walk_frames[i], _facing < 0, _walk_frames[0])
	else:
		_walk_t = 0.0
		_show_standing()


func _show_standing() -> void:
	if _idle_texture:
		_show(_idle_texture, _facing < 0)
	else:
		_show(normal_texture, _facing > 0)


## draw t with its feet on _feet, scaled to the character height.
## Walk frames share one canvas: measure them all by the first frame (size_from) so they don't jump.
func _show(t: Texture2D, mirror: bool, size_from: Texture2D = null) -> void:
	var ref := size_from if size_from else t
	var used := _used_rect(ref)
	var s := _height / float(used.size.y)
	sprite.texture = t
	sprite.scale = Vector2(s, s)
	sprite.flip_h = mirror
	var cx: float = used.get_center().x if size_from == null else ref.get_width() / 2.0
	sprite.offset = Vector2(-cx, -used.end.y)
	if mirror:
		sprite.offset.x = -t.get_width() - sprite.offset.x


var _used_cache := {}

func _used_rect(t: Texture2D) -> Rect2i:
	if not _used_cache.has(t):
		_used_cache[t] = t.get_image().get_used_rect()
	return _used_cache[t]
