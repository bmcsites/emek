extends Node2D
## Top-down 2D walker for the yard screens.
## The node's position is the character's feet. The feet must stay inside one of
## the walk_area polygons (set by the screen). Space/Enter (ui_accept) jumps.
##
## Walk frames (facing right) are read from res://Assets/characters/walk/<id>/walk_01.png ...
## (made by art_src/tools/slice_walk_sheet.gd: same canvas, head centred, feet on one baseline).
## Walking left mirrors them. Without walk frames the character only bobs.
## Standing after a walk uses walk/<id>/idle.png (facing right, mirrored for left); without it, the front drawing.
## After dance_delay seconds without moving, a dance loop plays from res://Assets/characters/dance/<id>/dance_01.png ...
## (same slicer, anchored at the feet). A character without dance frames just keeps standing.

@export var speed := 450.0            ## background pixels per second
@export var jump_height := 100.0
@export var jump_time := 0.6
@export var height_px := 230.0        ## character height in background pixels
@export var walk_fps := 14.0
@export var dance_delay := 3.0         ## seconds without moving before the dance starts
@export var dance_fps := 10.0

const ART := {
	"matos": ["res://Assets/characters/mini-game/matos-mini-game.png", "res://Assets/characters/mini-game/matos-jumpi-mini-game.png"],
	"poti": ["res://Assets/characters/mini-game/poti-mini-game.png", "res://Assets/characters/mini-game/poti-jumpi-mini-game.png"],
	"tziki": ["res://Assets/characters/tziki-mini-game.png", "res://Assets/characters/mini-game/tziki-jumpi-mini-game.png"],
}

var walk_area: Array[PackedVector2Array] = []
var _tex_stand: Texture2D
var _tex_jump: Texture2D
var _walk_frames: Array[Texture2D] = []
var _tex_side_idle: Texture2D        ## walk/<id>/idle.png: standing, facing right (optional)
var _walk_scale := 1.0
var _walk_offset := Vector2.ZERO
var _facing := 1                      ## 1 = right, -1 = left (0 = front, used only when there is no side drawing)
var _walk_t := 0.0
var _idle_t := 0.0                    ## seconds standing still
var _dance_frames: Array[Texture2D] = []
var _dance_scale := 1.0
var _dance_offset := Vector2.ZERO
var _jump_t := -1.0                   ## < 0 means on the ground

@onready var body: Sprite2D = $Body


func _ready() -> void:
	var id := "matos"
	# selected_name_eng is a plain string, so it survives scene changes
	# (selected_character is the selection screen's button, freed once that screen closes)
	if ART.has(GameState.selected_name_eng):
		id = GameState.selected_name_eng
	if test_character != "":
		id = test_character
	body.centered = false
	set_character(id)


func _unhandled_input(event: InputEvent) -> void:
	# test key: F2 switches between the main characters
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F2:
		var ids := ART.keys()
		set_character(ids[(ids.find(character_id) + 1) % ids.size()])
		test_character = character_id


var character_id := ""
static var test_character := ""        ## set by F2, kept when moving between screens

func set_character(id: String) -> void:
	if not ART.has(id):
		id = "matos"
	character_id = id
	# the character walking around is the one the mini-games use (also after F2 in tests)
	GameState.selected_name_eng = id
	_walk_frames.clear()
	_dance_frames.clear()
	_idle_t = 0.0
	_tex_side_idle = null
	_tex_stand = load(ART[id][0])
	_tex_jump = load(ART[id][1])
	for i in range(1, 17):
		var p := "res://Assets/characters/walk/%s/walk_%02d.png" % [id, i]
		if not ResourceLoader.exists(p):
			break
		_walk_frames.append(load(p))
	var idle_path := "res://Assets/characters/walk/%s/idle.png" % id
	if ResourceLoader.exists(idle_path):
		_tex_side_idle = load(idle_path)
	if not _walk_frames.is_empty():
		# one scale and anchor for all frames, so the figure does not jump between frames
		var used := _walk_frames[0].get_image().get_used_rect()
		_walk_scale = height_px / float(used.size.y)
		_walk_offset = Vector2(-_walk_frames[0].get_width() / 2.0, -used.end.y)
	for i in range(1, 65):
		var p := "res://Assets/characters/dance/%s/dance_%02d.png" % [id, i]
		if not ResourceLoader.exists(p):
			break
		_dance_frames.append(load(p))
	if not _dance_frames.is_empty():
		# frame 1 is a plain standing pose: use it to size the whole loop
		var used_d := _dance_frames[0].get_image().get_used_rect()
		_dance_scale = height_px / float(used_d.size.y)
		_dance_offset = Vector2(-_dance_frames[0].get_width() / 2.0, -used_d.end.y)
	_show_single(_tex_stand)


func _show_single(t: Texture2D) -> void:
	# a stand-alone drawing: feet to the node origin, scaled to height_px
	var used := t.get_image().get_used_rect()
	body.texture = t
	body.flip_h = false
	var s := height_px / float(used.size.y)
	body.scale = Vector2(s, s)
	body.offset = Vector2(-used.get_center().x, -used.end.y)


func _show_walk_frame(i: int) -> void:
	body.texture = _walk_frames[i]
	body.scale = Vector2(_walk_scale, _walk_scale)
	body.offset = _walk_offset
	body.flip_h = _facing < 0


func can_stand(p: Vector2) -> bool:
	if walk_area.is_empty():
		return true
	for poly in walk_area:
		if Geometry2D.is_point_in_polygon(p, poly):
			return true
	return false


func jump() -> void:
	if _jump_t < 0.0:
		_jump_t = 0.0


func _process(delta: float) -> void:
	var dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var step := dir * speed * delta
	var moved := false
	if step != Vector2.ZERO:
		var before := position
		if can_stand(position + step):
			position += step
		elif can_stand(position + Vector2(step.x, 0)):
			position.x += step.x
		elif can_stand(position + Vector2(0, step.y)):
			position.y += step.y
		moved = position != before
	if dir.x > 0.1:
		_facing = 1
	elif dir.x < -0.1:
		_facing = -1
	elif moved and _facing == 0:
		_facing = 1

	if Input.is_action_just_pressed("ui_accept"):
		jump()
	if moved or _jump_t >= 0.0 or dir != Vector2.ZERO:
		_idle_t = 0.0
	else:
		_idle_t += delta

	var lift := 0.0
	if _jump_t >= 0.0:
		_jump_t += delta
		var k := _jump_t / jump_time
		if k >= 1.0:
			_jump_t = -1.0
		else:
			lift = 4.0 * jump_height * k * (1.0 - k)

	var bob := 0.0
	body.rotation = 0.0
	if _jump_t >= 0.0:
		_show_single(_tex_jump)
		# the jump drawing faces left (toes point left): mirror it when facing right
		body.flip_h = _facing > 0
		if body.flip_h:
			body.offset.x = -body.texture.get_width() - body.offset.x
	elif moved and not _walk_frames.is_empty():
		_walk_t += delta
		_show_walk_frame(int(_walk_t * walk_fps) % _walk_frames.size())
	elif moved:
		# no walk frames for this character yet: small bob and sway
		_walk_t += delta
		_show_single(_tex_stand)
		bob = absf(sin(_walk_t * 11.0)) * 7.0
		body.rotation = sin(_walk_t * 11.0) * 0.04
	elif _idle_t >= dance_delay and not _dance_frames.is_empty():
		# standing still long enough: dance loop
		var i := int((_idle_t - dance_delay) * dance_fps) % _dance_frames.size()
		body.texture = _dance_frames[i]
		body.scale = Vector2(_dance_scale, _dance_scale)
		body.offset = _dance_offset
		body.flip_h = false
	else:
		_walk_t = 0.0
		if _facing != 0 and _tex_side_idle != null:
			# standing sideways, facing the last walking direction
			_show_single(_tex_side_idle)
			body.flip_h = _facing < 0
			if body.flip_h:
				body.offset.x = -body.texture.get_width() - body.offset.x
		else:
			# no side standing drawing yet: stand facing front
			_show_single(_tex_stand)
	body.position = Vector2(0, -lift - bob)
	queue_redraw()


func _draw() -> void:
	# ground shadow, smaller while in the air
	var lift := -body.position.y
	var k := clampf(1.0 - lift / (jump_height * 2.0), 0.6, 1.0)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.32))
	draw_circle(Vector2.ZERO, 46.0 * k * height_px / 230.0, Color(0, 0, 0, 0.32 * k))
