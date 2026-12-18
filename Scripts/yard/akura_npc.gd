class_name AkuraNpc
extends Node2D
## אאאקורה: walks around the yard screens looking for סתיוליטל.
## Added by yard_screen.gd (spawn()). The node's position is his feet, like the player.
## - Wanders between random points of the screen's biggest walk area, resting in between.
## - Passing near the player: stops, says the player's name and asks about סתיוליטל
##   (at most MAX_GREETS times per screen visit, GREET_GAP seconds apart).
## - Now and then shouts for סתיוליטל while walking (SHOUT_GAP seconds, random).
## Art: res://Assets/characters/npc/akura/ walk_01..08 (right), walkl_01..08 (left), idle_r, idle_l.

const ART_DIR := "res://Assets/characters/npc/akura/"
const CHANCE := 0.6                   ## chance to meet him on an outside screen
const HEIGHT_RATIO := 1.02             ## his height compared to the player on the same screen
const SPEED := 230.0                  ## at the yard's normal size (player 230 px tall)
const WALK_FPS := 9.0
const GREET_DIST := 300.0
const MAX_GREETS := 2
const GREET_GAP := 25.0
const SHOUT_GAP := Vector2(14.0, 26.0)
const SAY_TIME := 3.2

const SHOUTS := [
	"סתיוליטל!!!",
	"סתיוליטללללל איפה אתתת",
	"מישהו ראה את סתיוליטל?",
	"סתיו? ליטל? טל? מישהי?",
]

var walk_area: PackedVector2Array
## each screen draws people at its own size (player.height_px): he follows it
var height_px := 235.0
var _k := 1.0                          ## height_px / 235: distances and speed grow with it
var player: Node2D

var _right: Array[Texture2D] = []
var _left: Array[Texture2D] = []
var _idle_r: Texture2D
var _idle_l: Texture2D
var _scale := 1.0
var _offset_r := Vector2.ZERO
var _offset_l := Vector2.ZERO
var _idle_used := {}                  ## texture -> used rect (get_image() is slow, do it once)

var _target := Vector2.ZERO
var _rest := 0.0
var _walk_t := 0.0
var _facing := 1
var _greets := 0
var _since_greet := 999.0
var _shout_in := 0.0
var _talk_t := 0.0                    ## > 0 while saying something to the player (stands still)

var _body: Sprite2D
var _bubble: PanelContainer
var _label: Label


## Adds him to `screen` (maybe). `force` skips the dice roll (tests: AKURA=1).
static func spawn(screen: Node2D, player_node: Node2D, polygons: Array[PackedVector2Array]) -> void:
	if polygons.is_empty():
		return
	var force := OS.get_environment("AKURA") == "1"
	if not force and randf() > CHANCE:
		return
	var npc := AkuraNpc.new()
	npc.name = "Akura"
	var best: PackedVector2Array = polygons[0]
	for p in polygons:
		if _area(p) > _area(best):
			best = p
	npc.walk_area = best
	npc.player = player_node
	screen.add_child(npc)
	screen.move_child(npc, player_node.get_index())


static func _area(p: PackedVector2Array) -> float:
	var r := Rect2(p[0], Vector2.ZERO)
	for v in p:
		r = r.expand(v)
	return r.get_area()


func _ready() -> void:
	if player and "height_px" in player:
		height_px = player.height_px * HEIGHT_RATIO
	_k = height_px / 235.0
	for i in range(1, 17):
		var pr := ART_DIR + "walk_%02d.png" % i
		var pl := ART_DIR + "walkl_%02d.png" % i
		if ResourceLoader.exists(pr):
			_right.append(load(pr))
		if ResourceLoader.exists(pl):
			_left.append(load(pl))
	_idle_r = load(ART_DIR + "idle_r.png")
	_idle_l = load(ART_DIR + "idle_l.png")
	for t in [_idle_r, _idle_l]:
		_idle_used[t] = t.get_image().get_used_rect()
	var used_r := _right[0].get_image().get_used_rect()
	var used_l := _left[0].get_image().get_used_rect()
	_scale = height_px / float(used_r.size.y)
	_offset_r = Vector2(-_right[0].get_width() / 2.0, -used_r.end.y)
	_offset_l = Vector2(-_left[0].get_width() / 2.0, -used_l.end.y)

	_body = Sprite2D.new()
	_body.centered = false
	add_child(_body)
	_make_bubble()

	# start somewhere in the walk area, away from the player
	position = _random_point()
	for i in 20:
		if player == null or position.distance_to(player.position) > 700.0 * _k:
			break
		position = _random_point()
	_target = _random_point()
	_shout_in = randf_range(4.0, 9.0)
	modulate.a = 0.0
	create_tween().tween_property(self, "modulate:a", 1.0, 0.6)


func _make_bubble() -> void:
	_bubble = PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(1.0, 0.97, 0.88, 0.95)
	sb.border_color = Color(0.25, 0.15, 0.07)
	sb.set_border_width_all(3)
	sb.set_corner_radius_all(18)
	sb.content_margin_left = 18
	sb.content_margin_right = 18
	sb.content_margin_top = 8
	sb.content_margin_bottom = 10
	_bubble.add_theme_stylebox_override("panel", sb)
	_label = Label.new()
	_label.add_theme_font_size_override("font_size", int(34 * clampf(_k, 0.8, 1.3)))
	_label.add_theme_color_override("font_color", Color(0.25, 0.15, 0.07))
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_bubble.add_child(_label)
	_bubble.visible = false
	_bubble.z_index = 5
	add_child(_bubble)


func say(text: String, time := SAY_TIME) -> void:
	_label.text = text
	_bubble.visible = true
	_bubble.reset_size()
	_bubble.position = Vector2(-_bubble.size.x / 2.0, -height_px - _bubble.size.y - 18.0)
	_bubble.set_meta("left", time)


func _random_point() -> Vector2:
	var r := Rect2(walk_area[0], Vector2.ZERO)
	for v in walk_area:
		r = r.expand(v)
	for i in 30:
		var p := Vector2(randf_range(r.position.x + 30, r.end.x - 30), randf_range(r.position.y + 10, r.end.y - 10))
		if Geometry2D.is_point_in_polygon(p, walk_area):
			return p
	return r.get_center()


func _player_name() -> String:
	var names: Dictionary = HUD.NAMES if HUD else {}
	return names.get(GameState.selected_name_eng, GameState.selected_name)


func _process(delta: float) -> void:
	_since_greet += delta
	if _bubble.visible:
		var left: float = _bubble.get_meta("left") - delta
		_bubble.set_meta("left", left)
		if left <= 0.0:
			_bubble.visible = false

	# passing near the player: stop and ask
	if player and _greets < MAX_GREETS and _since_greet > GREET_GAP and _talk_t <= 0.0:
		if position.distance_to(player.position) < GREET_DIST * _k:
			_greets += 1
			_since_greet = 0.0
			_talk_t = SAY_TIME
			_facing = 1 if player.position.x > position.x else -1
			var who := _player_name()
			say("%s! ראית את סתיוליטל?" % who if who != "" else "ראית את סתיוליטל?")

	var moving := false
	if _talk_t > 0.0:
		_talk_t -= delta
		if _talk_t <= 0.0:
			_rest = randf_range(0.3, 1.0)
	elif _rest > 0.0:
		_rest -= delta
	else:
		var to := _target - position
		var step := SPEED * _k * delta
		if to.length() <= step:
			position = _target
			_target = _random_point()
			_rest = randf_range(0.8, 2.5)
		else:
			var next := position + to.normalized() * step
			if Geometry2D.is_point_in_polygon(next, walk_area):
				position = next
				moving = true
				if absf(to.x) > 4.0:
					_facing = 1 if to.x > 0 else -1
			else:
				_target = _random_point()

	# random shouts while walking around (not while talking to the player)
	_shout_in -= delta
	if _shout_in <= 0.0:
		_shout_in = randf_range(SHOUT_GAP.x, SHOUT_GAP.y)
		if _talk_t <= 0.0 and not _bubble.visible:
			say(SHOUTS[randi() % SHOUTS.size()], 2.6)

	_draw_body(moving, delta)
	_keep_depth_order()
	queue_redraw()


func _draw_body(moving: bool, delta: float) -> void:
	if moving:
		_walk_t += delta
		var frames := _right if _facing > 0 else _left
		_body.texture = frames[int(_walk_t * WALK_FPS) % frames.size()]
		_body.scale = Vector2(_scale, _scale)
		_body.offset = _offset_r if _facing > 0 else _offset_l
	else:
		_walk_t = 0.0
		var t := _idle_r if _facing > 0 else _idle_l
		var used: Rect2i = _idle_used[t]
		var s := height_px / float(used.size.y)
		_body.texture = t
		_body.scale = Vector2(s, s)
		_body.offset = Vector2(-used.get_center().x, -used.end.y)


func _keep_depth_order() -> void:
	# whoever stands lower on the screen is in front
	if player == null or get_parent() != player.get_parent():
		return
	var mine := get_index()
	var theirs := player.get_index()
	if position.y > player.position.y and mine < theirs:
		get_parent().move_child(self, theirs)
	elif position.y <= player.position.y and mine > theirs:
		get_parent().move_child(self, theirs)


func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, 0.32))
	draw_circle(Vector2.ZERO, 46.0 * height_px / 235.0, Color(0, 0, 0, 0.32))
