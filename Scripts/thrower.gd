extends Node2D

@onready var sprite: AnimatedSprite2D = $Sprite

func _ready():
	var name = GameState.selected_name_eng
	if not name in ["matos", "poti", "tziki"]:
		name = "matos"   # opened without choosing a character (tests)
	load_frames(name)

func load_frames(character_name: String):
	var sprite_path = "res://Assets/characters/mini-game/%s-trow.png" % character_name
	var texture: Texture2D = load(sprite_path)
	var frame_size = Vector2i(445, 905)

	var frames = SpriteFrames.new()
	frames.add_animation("idle")
	frames.add_animation("throw")

	# יצירת AtlasTexture במקום get_region
	var frame_idle = AtlasTexture.new()
	frame_idle.atlas = texture
	frame_idle.region = Rect2(Vector2(0, 0), frame_size)

	var frame_throw = AtlasTexture.new()
	frame_throw.atlas = texture
	frame_throw.region = Rect2(Vector2(445, 0), frame_size)

	frames.add_frame("idle", frame_idle)
	frames.add_frame("throw", frame_throw)

	sprite.frames = frames
	sprite.play("idle")

func play_idle():
	sprite.play("idle")

func play_throw():
	sprite.play("throw")
	await get_tree().create_timer(1.5).timeout
	sprite.play("idle")

func get_throw_position() -> Vector2:
	return $BallSocket.global_position
