extends RigidBody2D

@onready var sprite = $clothes

var charging := false
var force := 200.0
var max_force := 3000.0

var cloth_textures = [
	preload("res://Assets/rooms/trow/shirt.png"),
	preload("res://Assets/rooms/trow/underwear.png")
]

func _ready():
	randomize()
	var selected_texture = cloth_textures[randi() % cloth_textures.size()]
	sprite.texture = selected_texture
	gravity_scale = 0.0
	add_to_group("cloth_ball")
	
	var mat = PhysicsMaterial.new()
	mat.bounce = 0.6  # ערך גבוה יותר = יותר קפיצה
	mat.friction = 1.0  # חיכוך גבוה כדי שלא יחליק יותר מדי
	physics_material_override = mat

func _physics_process(delta):
	if charging:
		force = min(force + 800 * delta, max_force)

func start_charging():
	charging = true
	force = 0.0

func launch():
	charging = false
	var mouse_pos = get_global_mouse_position()
	var direction = (mouse_pos - global_position).normalized()

	gravity_scale = 1.0
	linear_velocity = direction * force
	force = 0.0
