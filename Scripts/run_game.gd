extends Node2D
## "בדרך לשינווה": a 2D runner from the valley to the Shinwa hot-dog stand in Afula.
## The character runs right on its own; Up jumps, Space (or Down) slides. 3 lives, 30 coins.
## A round arrow before each obstacle says what to do: green up = jump, orange down = slide.
## Win = reach the counter with at least 20 coins and at least one life.
##
## The track is one fixed, distance-based layout (same for every character): REGIONS are
## backdrops (Assets/run_game/backdrop) on one ground line; OBSTACLES and COINS sit at a fraction
## of their region. Nothing is random. All art comes from spec/images/run-game (see spec/mini-games.md).
## Built in code; the scene file only holds this script.

const GAME_KEY := "run-game"          ## key in GameState.mini_games_results[<character>]
const COINS_TO_WIN := 20
const LIVES := 3
const EXIT_SCENE := "res://Scenes/yard/gate.tscn"
const EXIT_SPAWN := "from_run"
const ART := "res://Assets/run_game/"

# ---- screen and track ----
const SCREEN := Vector2(1920, 1080)
## sizes: the runner (~335 px) runs on the near sidewalk, so it is taller than the fences, tables and
## people drawn in the backdrops
const GROUND_TOP := 790.0            ## backdrops end here, the ground strip starts here
const GROUND_H := 290.0              ## the ground strip is scaled to this height
const BACK_H := 790.0                ## backdrops are scaled to fill the screen above the ground exactly
const FEET_Y := 905.0                ## the running line (feet of the player and bottoms of obstacles)
const PLAYER_X := 380.0              ## where the player stays on screen while the world scrolls
const PLAYER_SCALE := 1.12           ## 336x336 frames, anchor (168, 326)
const FRAME_ANCHOR := Vector2(168, 326)

# ---- movement ----
const SPEED_START := 535.0           ## px/s, grows with the distance to SPEED_END
const SPEED_END := 740.0
const SPEED_ARRIVE := 260.0          ## slows down to this in the last region, then stops at the counter
const JUMP_V := 2100.0
const GRAVITY := 5120.0
const FAST_FALL := 7000.0            ## extra gravity while Down is held in the air
const JUMP_BUFFER := 0.14            ## a jump pressed this long before landing still happens on landing
const INVULN := 1.4                  ## after a hit
const HURT_SHOW := 0.38              ## how long the hurt frame shows after a hit
const START_DELAY := 1.0

# ---- player boxes (same for every character) ----
const BOX_W := 70.0
const BOX_STAND := 305.0
const BOX_AIR := 280.0
const BOX_SLIDE := 140.0
const BOX_SLIDE_W := 155.0

## regions in order: [backdrop, ground type, copies]. Copies alternate normal / mirrored, so the edges meet;
## pictures with writing on them have one copy only.
const REGIONS := [
	["01-valley", "walk", 2],
	["02-fields", "dirt", 3],
	["03-harvest", "dirt", 3],
	["04-bus-stop", "dirt", 2],
	["05-roundabout", "road", 3],
	["06-neighborhood", "road", 3],
	["07-central-station", "walk", 1],
	["08-park", "walk", 3],
	["09-shops", "walk", 3],
	["10-kinor-david", "walk", 1],
	["11-market", "road", 1],
	["12-junction", "walk", 1],
	["13-shinwa", "walk", 1],
]
## ground transitions: "<left type>-<right type>" -> [file, mirrored]
const GROUND_JOINS := {
	"walk-dirt": ["walk-dirt", false],
	"dirt-road": ["dirt-road", false],
	"road-walk": ["road-walk", false],
	"walk-road": ["road-walk", true],
}
## the counter in 13-shinwa: the player stops here (fraction of the picture's width)
const COUNTER_FRAC := 0.66
const SELLER_FRAC := Vector2(0.71, 0.62) ## the seller's head in the picture: the speech bubble sits above it

## obstacle art: kind, height on screen, lift (px above the running line, for hanging things),
## hit box as fractions of the picture (x0, y0, x1, y1). Slide obstacles hit only at the bar on top.
const OBSTACLE_ART := {
	"rocks": ["jump", 143.0, 0.0, [0.16, 0.31, 0.84, 1.00]],
	"hay": ["jump", 157.0, 0.0, [0.14, 0.26, 0.86, 1.00]],
	"log": ["jump", 127.0, 0.0, [0.12, 0.31, 0.88, 1.00]],
	"crates": ["jump", 180.0, 0.0, [0.16, 0.18, 0.84, 1.00]],
	"bin": ["jump", 187.0, 0.0, [0.20, 0.16, 0.80, 1.00]],
	"bicycle": ["jump", 173.0, 0.0, [0.16, 0.26, 0.84, 1.00]],
	"cup": ["jump", 187.0, 0.0, [0.18, 0.31, 0.82, 1.00]],
	"tefillin": ["jump", 247.0, 0.0, [0.31, 0.14, 0.66, 1.00]],
	"luggage": ["jump", 203.0, 0.0, [0.16, 0.16, 0.84, 1.00]],
	"bench": ["jump", 157.0, 0.0, [0.12, 0.21, 0.88, 1.00]],
	"scooter": ["jump", 180.0, 0.0, [0.21, 0.18, 0.79, 1.00]],
	"queue": ["jump", 226.0, 0.0, [0.14, 0.12, 0.86, 1.00]],
	"chair": ["jump", 187.0, 0.0, [0.26, 0.24, 0.74, 1.00]],
	"table": ["slide", 354.0, 0.0, [0.02, 0.2, 0.98, 0.47]],
	"workers": ["slide", 281.0, 0.0, [0.0, 0.12, 1.0, 0.33]],
	"barrier": ["slide", 360.0, 0.0, [0.25, 0.28, 1.0, 0.5]],
	"sign": ["slide", 300.0, 173.0, [0.05, 0.42, 0.95, 0.95]],
	"laundry": ["slide", 270.0, 168.0, [0.15, 0.08, 0.85, 0.93]],
	"branch": ["slide", 180.0, 219.0, [0.0, 0.15, 1.0, 0.95]],
}
## the track: [region index, fraction of the region, obstacle]
## The station and Kinor David are one picture each, too short for all their obstacles with room to land:
## the station's sign hangs at the end of the neighbourhood and its luggage stands at the start of the park.
## No queue obstacle (the creator's choice): the queue drawn in Kinor David is only scenery.
## Branches only in the fields (no trees as obstacles in town). The end of the track is the fastest part,
## so the market has only its barrier. Every gap between two obstacles is at least ~1 second.
const OBSTACLES := [
	[1, 0.15, "rocks"], [1, 0.38, "branch"], [1, 0.6, "rocks"], [1, 0.82, "branch"],
	[2, 0.15, "hay"], [2, 0.38, "log"], [2, 0.6, "hay"], [2, 0.82, "log"],
	[3, 0.25, "crates"], [3, 0.55, "sign"], [3, 0.85, "crates"],
	[4, 0.15, "bin"], [4, 0.4, "barrier"], [4, 0.65, "bin"], [4, 0.88, "barrier"],
	[5, 0.15, "bicycle"], [5, 0.42, "laundry"], [5, 0.68, "bicycle"], [5, 0.92, "sign"],
	[6, 0.3, "cup"], [6, 0.85, "tefillin"],
	[7, 0.12, "luggage"], [7, 0.35, "bench"], [7, 0.6, "barrier"], [7, 0.85, "bench"],
	[8, 0.15, "scooter"], [8, 0.4, "workers"], [8, 0.6, "scooter"], [8, 0.83, "workers"],
	[9, 0.22, "chair"], [9, 0.85, "table"],
	[10, 0.55, "barrier"],
	[11, 0.55, "bin"],
]
## 30 coins: [region, fraction, height] on the running line (height in px above it), or
## ["over", obstacle index] (above it, at the height of a jump's top),
## ["under", obstacle index, offset] (under the bar: sliding through takes it).
const COINS := [
	[0, 0.35, 75.0], [0, 0.45, 75.0], [0, 0.55, 75.0], [0, 0.7, 400.0], [0, 0.88, 400.0],
	["over", 0], ["under", 1, 0.0], ["over", 2],
	["over", 4], ["over", 5], ["over", 6],
	["over", 8], ["under", 9, 0.0],
	["over", 11], ["under", 12, 0.0],
	["over", 15], ["under", 16, 0.0],
	["over", 19], ["over", 20],
	["over", 21], ["under", 23, 0.0],
	["over", 25], ["under", 26, 0.0],
	["over", 29], [9, 0.5, 75.0], ["under", 30, 0.0],
	["under", 31, -0.22], ["under", 31, 0.22],
	[11, 0.25, 75.0], ["over", 32],
]

const INK := Color(0.17, 0.1, 0.04)
const OUTLINE_PX := 4.0          ## dark outline around obstacles
const ARROW_GAP := 70.0          ## a jump arrow floats this far above the obstacle's hit box
const ARROW_UNDER := 120.0       ## a slide arrow floats this high above the running line, under the bar
const ARROW_BOB := 14.0          ## how far the arrows move up and down
const GREEN := Color(0.2, 0.55, 0.12)

enum State { READY, RUN, DEAD, ARRIVED }

# ---- test hooks (set by test scripts) ----
var bot := false            ## plays by itself
var bot_dodge := true       ## the bot jumps and slides over obstacles
var coin_cap := 999         ## coins above this are taken away (to test arriving with 19 / 20)
var bot_late := 0.0         ## the bot jumps this many seconds late (negative: early), to test how forgiving jumps are

var state := State.READY
var lives := LIVES
var coins := 0
var run_time := 0.0
var _won := false

var _char := "poti"
var _world: Node2D
var _player: AnimatedSprite2D
var _region_x: Array[float] = []   ## start x of each region
var _region_w: Array[float] = []
var _world_len := 0.0
var _finish_x := 0.0
var _start_x := 0.0
var _obstacles: Array[Dictionary] = []  ## {name, kind, hit: Rect2, x, touched}
var _coins: Array[Dictionary] = []      ## {pos, node, taken}
var _arrows: Array[Node2D] = []

var _px := PLAYER_X        ## player's x in the world
var _feet := FEET_Y        ## player's feet y
var _vy := 0.0
var _grounded := true
var _sliding := false
var _jump_buffer := 0.0
var _invuln := 0.0
var _hurt_show := 0.0
var _land_show := 0.0
var _slide_time := 0.0      ## how long the current slide is held (slide0 first, then slide1)
var _unslide := 0.0         ## standing up: slide0 shows for a moment
var _start_wait := START_DELAY
var _dust_wait := 0.0
var _dead_time := 0.0
var _scroll := 0.0
var _anim_textures := {}

# UI
var _hearts: Array[TextureRect] = []
var _coin_label: Label
var _check: TextureRect
var _bar_fill: ColorRect
var _bar_marker: TextureRect
var _hint: Label
var _end_layer: Control
var _bubble: PanelContainer


func _ready() -> void:
	_char = GameState.selected_name_eng if GameState.selected_name_eng in GameState.CHARACTER_NAMES else "poti"
	_add_actions()
	_world = Node2D.new()
	_world.name = "World"
	add_child(_world)
	_build_track()
	_build_player()
	_build_ui()
	_update_view()


## input actions (so the mobile buttons of phase B can use the same names)
func _add_actions() -> void:
	for a in [["run_jump", [KEY_UP, KEY_W]], ["run_slide", [KEY_SPACE, KEY_DOWN, KEY_S]]]:
		if InputMap.has_action(a[0]):
			continue
		InputMap.add_action(a[0])
		for k in a[1]:
			var e := InputEventKey.new()
			e.physical_keycode = k
			InputMap.action_add_event(a[0], e)


# ======================= building the track =======================

func _build_track() -> void:
	var x := 0.0
	for i in REGIONS.size():
		var tex: Texture2D = load(ART + "backdrop/%s.png" % REGIONS[i][0])
		var s := BACK_H / tex.get_height()
		var w := tex.get_width() * s
		_region_x.append(x)
		_region_w.append(w * REGIONS[i][2])
		for c in REGIONS[i][2]:
			var sp := Sprite2D.new()
			sp.texture = tex
			sp.centered = false
			sp.scale = Vector2(s, s)
			sp.flip_h = c % 2 == 1
			sp.position = Vector2(x + c * w, GROUND_TOP - BACK_H)
			sp.z_index = -10
			_world.add_child(sp)
		x += w * REGIONS[i][2]
	_world_len = x
	var last := REGIONS.size() - 1
	_finish_x = _region_x[last] + _region_w[last] * COUNTER_FRAC
	_start_x = PLAYER_X
	_build_ground()
	for o in OBSTACLES:
		_add_obstacle(o)
	for c in COINS:
		_add_coin(c)
	if OS.get_environment("RUN_DEBUG") == "1":
		for o in _obstacles:
			var r := ColorRect.new()
			r.color = Color(1, 0, 0, 0.35)
			r.position = o.hit.position
			r.size = o.hit.size
			r.z_index = 5
			_world.add_child(r)


func _ground_tex(name: String) -> Texture2D:
	return load(ART + "ground/%s.png" % name)


func _build_ground() -> void:
	var gs := GROUND_H / 413.0
	# transitions centred on the region borders where the ground type changes
	var joins: Array = []   # [x_from, x_to, texture, mirrored]
	for i in range(1, REGIONS.size()):
		var key: String = REGIONS[i - 1][1] + "-" + REGIONS[i][1]
		if GROUND_JOINS.has(key):
			var t := _ground_tex(GROUND_JOINS[key][0])
			var w := t.get_width() * gs
			joins.append([_region_x[i] - w / 2, _region_x[i] + w / 2, t, GROUND_JOINS[key][1]])
	var x := 0.0
	var j := 0
	while x < _world_len:
		if j < joins.size() and x >= joins[j][0] - 0.5:
			_ground_piece(joins[j][2], joins[j][0], joins[j][1] - joins[j][0], gs, joins[j][3])
			x = joins[j][1]
			j += 1
			continue
		var stop: float = joins[j][0] if j < joins.size() else _world_len
		var t := _ground_tex(_ground_type_at(x))
		var w := minf(t.get_width() * gs, stop - x)
		_ground_piece(t, x, w, gs, false)
		x += w


func _ground_type_at(x: float) -> String:
	for i in range(REGIONS.size() - 1, -1, -1):
		if x >= _region_x[i] - 0.5:
			return REGIONS[i][1]
	return REGIONS[0][1]


func _ground_piece(t: Texture2D, x: float, w: float, gs: float, mirrored: bool) -> void:
	var sp := Sprite2D.new()
	sp.texture = t
	sp.centered = false
	sp.flip_h = mirrored
	sp.region_enabled = true
	sp.region_rect = Rect2(0, 0, ceilf(w / gs) + 1.0, t.get_height())
	sp.scale = Vector2(gs, gs)
	sp.position = Vector2(x, GROUND_TOP)
	sp.z_index = -5
	_world.add_child(sp)


func _add_obstacle(o: Array) -> void:
	var name: String = o[2]
	var a: Array = OBSTACLE_ART[name]
	var tex: Texture2D = load(ART + "obstacles/%s.png" % name)
	var s: float = a[1] / tex.get_height()
	var size := tex.get_size() * s
	var cx: float = _region_x[o[0]] + _region_w[o[0]] * o[1]
	var bottom: float = FEET_Y + 6.0 - a[2]
	var art := Rect2(cx - size.x / 2, bottom - size.y, size.x, size.y)
	# a dark outline (the same picture in brown, a bit bigger, behind it) so it stands out from the backdrop
	var outline := Sprite2D.new()
	outline.texture = tex
	outline.centered = false
	outline.modulate = Color(0.12, 0.07, 0.02, 0.85)
	var line_px := OUTLINE_PX * (1.6 if a[2] > 0.0 else 1.0)  # hanging things get a thicker line
	outline.scale = Vector2((size.x + line_px * 2.0) / tex.get_width(), (size.y + line_px * 2.0) / tex.get_height())
	outline.position = art.position - Vector2(line_px, line_px)
	_world.add_child(outline)
	var sp := Sprite2D.new()
	sp.texture = tex
	sp.centered = false
	sp.scale = Vector2(s, s)
	sp.position = art.position
	_world.add_child(sp)
	_add_holders(name, art)
	if a[2] > 0.0:  # hanging: a shadow on the ground under it
		var sh := Polygon2D.new()
		sh.polygon = _ellipse(Vector2(cx, FEET_Y + 8.0), Vector2(size.x * 0.45, 16.0), 24)
		sh.color = Color(0, 0, 0, 0.3)
		sh.z_index = -1
		_world.add_child(sh)
	var f: Array = a[3]
	var hit := Rect2(art.position.x + art.size.x * f[0], art.position.y + art.size.y * f[1],
		art.size.x * (f[2] - f[0]), art.size.y * (f[3] - f[1]))
	_obstacles.append({"name": name, "kind": a[0], "hit": hit, "x": cx, "touched": false})
	# the arrow: above a jump obstacle, under the bar of a slide obstacle (near its front, the coin is in the middle)
	if a[0] == "jump":
		_add_arrow(Vector2(cx, hit.position.y - ARROW_GAP), true)
	else:
		_add_arrow(Vector2(hit.position.x + 70.0, FEET_Y - ARROW_UNDER), false)


## a round sign that bobs up and down: green with an up arrow above a jump obstacle,
## orange with a down arrow under a slide obstacle
func _add_arrow(pos: Vector2, jump: bool) -> void:
	var n := Node2D.new()
	n.position = pos
	n.set_meta("base_y", pos.y)
	n.z_index = 1
	var ring := Polygon2D.new()
	ring.polygon = _ellipse(Vector2.ZERO, Vector2(46, 46), 32)
	ring.color = INK
	n.add_child(ring)
	var disc := Polygon2D.new()
	disc.polygon = _ellipse(Vector2.ZERO, Vector2(40, 40), 32)
	disc.color = Color(0.3, 0.68, 0.16) if jump else Color(0.95, 0.55, 0.1)
	n.add_child(disc)
	var arrow := Polygon2D.new()
	var pts := PackedVector2Array([Vector2(0, -27), Vector2(23, -2), Vector2(10, -2), Vector2(10, 25),
		Vector2(-10, 25), Vector2(-10, -2), Vector2(-23, -2)])
	if not jump:
		for i in pts.size():
			pts[i].y = -pts[i].y
	arrow.polygon = pts
	arrow.color = Color(1, 0.98, 0.9)
	n.add_child(arrow)
	_world.add_child(n)
	_arrows.append(n)


## what holds a hanging obstacle up: the branch hangs on two ropes from above the screen,
## the laundry line is tied to two poles. Only pictures: they never hit.
func _add_holders(name: String, art: Rect2) -> void:
	var lines: Array = []
	if name == "branch":
		for fx in [0.2, 0.8]:
			var x: float = art.position.x + art.size.x * fx
			lines.append([Vector2(x, -10.0), Vector2(x, art.position.y + art.size.y * 0.45), 6.0])
	elif name == "laundry":
		for fx in [0.03, 0.97]:
			var x: float = art.position.x + art.size.x * fx
			lines.append([Vector2(x, art.position.y - 10.0), Vector2(x, FEET_Y + 4.0), 12.0])
	for l in lines:
		var ln := Line2D.new()
		ln.points = PackedVector2Array([l[0], l[1]])
		ln.width = l[2]
		ln.default_color = Color(0.36, 0.24, 0.12)
		ln.z_index = -1
		_world.add_child(ln)


func _ellipse(c: Vector2, r: Vector2, n: int) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in n:
		var t := TAU * i / n
		pts.append(c + Vector2(cos(t) * r.x, sin(t) * r.y))
	return pts


func _add_coin(c: Array) -> void:
	var pos: Vector2
	if c[0] is String:
		var o: Dictionary = _obstacles[c[1]]
		if c[0] == "over":
			# at the top of a jump the player's box is above the obstacle: the coin sits there
			pos = Vector2(o.x, FEET_Y - JUMP_V * JUMP_V / (2.0 * GRAVITY) - 40.0)
		else:
			pos = Vector2(o.x + o.hit.size.x * c[2], FEET_Y - 48.0)
	else:
		pos = Vector2(_region_x[c[0]] + _region_w[c[0]] * c[1], FEET_Y - c[2])
	var sp := _anim_sprite("coin", 9.0, true, 0.32)
	sp.position = pos
	sp.z_index = 1
	sp.play("default")
	_world.add_child(sp)
	_coins.append({"pos": pos, "node": sp, "taken": false})


## AnimatedSprite2D from fx/<name>0..3 (centred)
func _anim_sprite(name: String, fps: float, loop: bool, scale_k: float) -> AnimatedSprite2D:
	var sf := SpriteFrames.new()
	sf.set_animation_speed("default", fps)
	sf.set_animation_loop("default", loop)
	for i in 4:
		sf.add_frame("default", _tex(ART + "fx/%s%d.png" % [name, i]))
	var sp := AnimatedSprite2D.new()
	sp.sprite_frames = sf
	sp.scale = Vector2(scale_k, scale_k)
	return sp


func _tex(path: String) -> Texture2D:
	if not _anim_textures.has(path):
		_anim_textures[path] = load(path)
	return _anim_textures[path]


func _fx(name: String, pos: Vector2, scale_k: float, in_world: bool) -> void:
	var sp := _anim_sprite(name, 16.0, false, scale_k)
	sp.position = pos
	sp.z_index = 3
	(_world if in_world else self).add_child(sp)
	sp.animation_finished.connect(sp.queue_free)
	sp.play("default")


# ======================= the player =======================

func _build_player() -> void:
	var sf := SpriteFrames.new()
	sf.remove_animation("default")
	for a in [["run", 4, 8.0, true], ["jump", 4, 1.0, false], ["slide", 2, 1.0, false],
			["hurt", 2, 1.0, false], ["win", 4, 4.0, false]]:
		sf.add_animation(a[0])
		sf.set_animation_speed(a[0], a[2])
		sf.set_animation_loop(a[0], a[3])
		for i in a[1]:
			sf.add_frame(a[0], _tex(ART + "characters/%s/%s%d.png" % [_char, a[0], i]))
	_player = AnimatedSprite2D.new()
	_player.name = "Runner"
	_player.sprite_frames = sf
	_player.centered = false
	_player.offset = -FRAME_ANCHOR
	_player.scale = Vector2(PLAYER_SCALE, PLAYER_SCALE)
	_player.z_index = 2
	add_child(_player)
	_show("run", 0)


func _show(anim: String, frame: int, playing := false) -> void:
	if _player.animation != anim:
		_player.animation = anim
	if playing:
		if not _player.is_playing():
			_player.play(anim)
	else:
		_player.pause()
		_player.frame = frame


func _box(standing := false) -> Rect2:
	if _sliding and not standing:
		return Rect2(_px - BOX_SLIDE_W / 2 + 10, _feet - BOX_SLIDE, BOX_SLIDE_W, BOX_SLIDE)
	var h := BOX_STAND if (_grounded or standing) else BOX_AIR
	return Rect2(_px - BOX_W / 2, _feet - h, BOX_W, h)


func _speed() -> float:
	var last_x := _region_x[REGIONS.size() - 1]
	if _px >= last_x:
		var k := clampf((_px - last_x) / (_finish_x - last_x), 0.0, 1.0)
		return lerpf(SPEED_END, SPEED_ARRIVE, k)
	var p := clampf((_px - _start_x) / (last_x - _start_x), 0.0, 1.0)
	return lerpf(SPEED_START, SPEED_END, p)


# ======================= the game loop =======================

func _physics_process(delta: float) -> void:
	match state:
		State.READY:
			_start_wait -= delta
			if _start_wait <= 0.0:
				state = State.RUN
				_show("run", 0, true)
		State.RUN:
			run_time += delta
			_run_step(delta)
		State.DEAD:
			_dead_time += delta
			_fall(delta)
			if _dead_time > 0.35:
				_show("hurt", 1)
			if _dead_time > 1.3 and _end_layer == null:
				_show_end()
		State.ARRIVED:
			pass
	_update_view()
	_update_ui()


func _wants_jump() -> bool:
	return Input.is_action_just_pressed("run_jump") or (bot and _bot_jump())


func _wants_slide() -> bool:
	return Input.is_action_pressed("run_slide") or (bot and _bot_slide())


func _run_step(delta: float) -> void:
	var v := _speed()
	_px += v * delta
	_invuln = maxf(_invuln - delta, 0.0)
	_hurt_show = maxf(_hurt_show - delta, 0.0)
	_land_show = maxf(_land_show - delta, 0.0)
	_jump_buffer = maxf(_jump_buffer - delta, 0.0)
	_unslide = maxf(_unslide - delta, 0.0)
	_slide_time = _slide_time + delta if _sliding else 0.0

	if _wants_jump():
		_jump_buffer = JUMP_BUFFER
	var slide_held := _wants_slide()

	if _grounded:
		if _jump_buffer > 0.0 and (not _sliding or _can_stand()):
			_sliding = false
			_grounded = false
			_vy = -JUMP_V
			_jump_buffer = 0.0
			_fx("dust", Vector2(_px - 20, _feet - 30), 0.45, true)
		elif slide_held:
			_sliding = true
		elif _sliding and _can_stand():
			_sliding = false
			_unslide = 0.1
	else:
		_vy += (GRAVITY + (FAST_FALL if slide_held else 0.0)) * delta
		_feet += _vy * delta
		if _feet >= FEET_Y:
			_feet = FEET_Y
			_vy = 0.0
			_grounded = true
			_land_show = 0.1
			_sliding = slide_held

	# dust while running and sliding
	_dust_wait -= delta
	if _grounded and _dust_wait <= 0.0:
		_dust_wait = 0.16 if _sliding else 0.42
		_fx("dust", Vector2(_px - 40, _feet - 26), 0.4 if _sliding else 0.3, true)

	_check_obstacles()
	_check_coins()
	_animate(v)

	if _px >= _finish_x:
		_px = _finish_x
		_arrive()


func _can_stand() -> bool:
	var r := _box(true)
	for o in _obstacles:
		if o.kind == "slide" and r.intersects(o.hit):
			return false
	return true


func _check_obstacles() -> void:
	var r := _box()
	for o in _obstacles:
		if o.touched or absf(o.x - _px) > 600.0:
			continue
		if r.intersects(o.hit):
			o.touched = true  # one obstacle never hits twice
			if _invuln <= 0.0:
				_hit()
				if state != State.RUN:
					return


func _hit() -> void:
	lives -= 1
	_invuln = INVULN
	_hurt_show = HURT_SHOW
	_fx("hit", Vector2(_px - _scroll + 10, _feet - 190), 0.8, false)
	if lives <= 0:
		lives = 0
		state = State.DEAD
		_sliding = false
		_show("hurt", 0)


func _check_coins() -> void:
	var r := _box().grow(26.0)
	for c in _coins:
		if c.taken or absf(c.pos.x - _px) > 300.0:
			continue
		if r.has_point(c.pos):
			c.taken = true
			c.node.queue_free()
			if coins >= coin_cap:
				continue
			coins += 1
			_fx("pickup", c.pos, 0.35, true)


func _fall(delta: float) -> void:
	if _feet < FEET_Y:
		_vy += GRAVITY * delta
		_feet = minf(_feet + _vy * delta, FEET_Y)


func _animate(v: float) -> void:
	if _hurt_show > 0.0:
		_show("hurt", 0)
	elif not _grounded:
		if _vy < -JUMP_V * 0.75:
			_show("jump", 0)
		elif _vy < -JUMP_V * 0.2:
			_show("jump", 1)
		else:
			_show("jump", 2)
	elif _sliding:
		_show("slide", 1 if _slide_time > 0.1 else 0)
	elif _land_show > 0.0:
		_show("jump", 3)
	elif _unslide > 0.0:
		_show("slide", 0)  # back up through slide0
	else:
		_show("run", 0, true)
		_player.speed_scale = v / SPEED_START
	# blink while invulnerable
	_player.modulate.a = 0.45 if (_invuln > 0.0 and int(_invuln * 10.0) % 2 == 0) else 1.0


func _arrive() -> void:
	state = State.ARRIVED
	_sliding = false
	_feet = FEET_Y
	_player.modulate.a = 1.0
	_won = coins >= COINS_TO_WIN and lives > 0
	if _won:
		_record_win()
		_player.speed_scale = 1.0
		_player.animation = "win"
		_player.frame = 0
		_player.play("win")
		_say("בתאבון אחי!")
		get_tree().create_timer(1.6).timeout.connect(_show_end)
	else:
		_show("jump", 0)
		_say("אחי, חסר לך שקל." if coins == COINS_TO_WIN - 1 else "אין כסף, אין נקניקייה.")
		get_tree().create_timer(1.4).timeout.connect(_show_end)


## the mission is marked done once, the first time the run is won
func _record_win() -> void:
	var all: Dictionary = GameState.mini_games_results
	if not all.has(_char):
		all[_char] = {}
	var r: Dictionary = all[_char].get(GAME_KEY, {})
	r["best_coins"] = maxi(int(r.get("best_coins", 0)), coins)
	if not r.get("completed", false):
		r["completed"] = true
		r["won"] = true
	all[_char][GAME_KEY] = r


func _update_view() -> void:
	var t := Time.get_ticks_msec() / 1000.0
	for ar in _arrows:
		ar.position.y = ar.get_meta("base_y") + sin(t * 6.0) * ARROW_BOB
	_scroll = clampf(_px - PLAYER_X, 0.0, _world_len - SCREEN.x)
	_world.position.x = -_scroll
	_player.position = Vector2(_px - _scroll, _feet + 4.0)


# ======================= the bot (tests) =======================

func _bot_next(kind: String) -> Dictionary:
	for o in _obstacles:
		if o.kind == kind and o.hit.end.x > _px - BOX_W:
			return o
	return {}


func _bot_jump() -> bool:
	if not _grounded:
		return false
	var v := _speed()
	var half := v * JUMP_V / GRAVITY - v * bot_late  # distance to the top of the jump
	if bot_dodge:
		var o := _bot_next("jump")
		if not o.is_empty() and o.x - _px <= half and o.x - _px > half - 40.0:
			return true
	for c in _coins:
		if not c.taken and c.pos.y < FEET_Y - 200.0 and c.pos.x - _px <= half * 0.8 and c.pos.x - _px > half * 0.8 - 40.0:
			return true
	return false


func _bot_slide() -> bool:
	if not bot_dodge:
		return false
	var o := _bot_next("slide")
	if o.is_empty():
		return false
	# down from just before the bar until standing up would clear it
	return o.hit.position.x - (_px + BOX_SLIDE_W) < _speed() * 0.12 and o.hit.end.x > _px - BOX_W / 2 - 4.0


# ======================= UI =======================

func _build_ui() -> void:
	var ui := CanvasLayer.new()
	ui.layer = 10
	ui.name = "UI"
	add_child(ui)

	# hearts (top right)
	for i in LIVES:
		var h := TextureRect.new()
		h.texture = _tex(ART + "ui/heart.png")
		h.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		h.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		h.size = Vector2(78, 70)
		h.position = Vector2(SCREEN.x - 110 - i * 86, 28)
		ui.add_child(h)
		_hearts.append(h)

	# coins (top left): icon, n/20, check at 20, on a cream plate so they read on any backdrop
	var plate := Panel.new()
	var psb := StyleBoxFlat.new()
	psb.bg_color = Color(0.98, 0.91, 0.76, 0.92)
	psb.border_color = Color(0.98, 0.78, 0.2)
	psb.set_border_width_all(5)
	psb.set_corner_radius_all(22)
	plate.add_theme_stylebox_override("panel", psb)
	plate.position = Vector2(14, 16)
	plate.size = Vector2(360, 96)
	ui.add_child(plate)
	var ci := TextureRect.new()
	ci.texture = _tex(ART + "fx/coin0.png")
	ci.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ci.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ci.size = Vector2(84, 84)
	ci.position = Vector2(26, 22)
	ui.add_child(ci)
	_coin_label = _label(52, INK)
	_coin_label.position = Vector2(116, 30)
	_coin_label.size = Vector2(200, 70)
	_coin_label.text_direction = Control.TEXT_DIRECTION_LTR
	ui.add_child(_coin_label)
	_check = TextureRect.new()
	_check.texture = _tex(ART + "ui/check.png")
	_check.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_check.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_check.size = Vector2(70, 62)
	_check.position = Vector2(290, 30)
	_check.visible = false
	ui.add_child(_check)

	# progress bar (top centre) with the hot dog at the end
	var bar_w := 720.0
	var bar := Panel.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.98, 0.91, 0.76)
	sb.border_color = INK
	sb.set_border_width_all(4)
	sb.set_corner_radius_all(14)
	bar.add_theme_stylebox_override("panel", sb)
	bar.position = Vector2((SCREEN.x - bar_w) / 2 - 30, 50)
	bar.size = Vector2(bar_w, 30)
	ui.add_child(bar)
	_bar_fill = ColorRect.new()
	_bar_fill.color = Color(0.45, 0.62, 0.12)
	_bar_fill.position = Vector2(6, 6)
	_bar_fill.size = Vector2(0, 18)
	bar.add_child(_bar_fill)
	var dog := TextureRect.new()
	dog.texture = _tex(ART + "ui/hotdog.png")
	dog.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	dog.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	dog.size = Vector2(96, 70)
	dog.position = bar.position + Vector2(bar_w - 8, -20)
	ui.add_child(dog)
	_bar_marker = TextureRect.new()
	_bar_marker.texture = _tex(ART + "characters/%s/run0.png" % _char)
	_bar_marker.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_bar_marker.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_bar_marker.size = Vector2(70, 70)
	_bar_marker.set_meta("x0", bar.position.x - 35)
	_bar_marker.set_meta("w", bar_w)
	_bar_marker.position = Vector2(bar.position.x - 35, 30)
	ui.add_child(_bar_marker)

	# how to play (fades after the first obstacles)
	_hint = _label(40, INK)
	_hint.text = "חץ למעלה: קפיצה      רווח: החלקה\nאספו 20 מטבעות והגיעו לשינווה!"
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint.position = Vector2(0, 170)
	_hint.size = Vector2(SCREEN.x, 120)
	_hint.add_theme_color_override("font_outline_color", Color(0.98, 0.91, 0.76))
	_hint.add_theme_constant_override("outline_size", 12)
	ui.add_child(_hint)


func _label(size: int, color: Color) -> Label:
	var l := Label.new()
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	return l


func _update_ui() -> void:
	for i in _hearts.size():
		_hearts[i].texture = _tex(ART + ("ui/heart.png" if i < lives else "ui/empty.png"))
	_coin_label.text = "%d/%d" % [coins, COINS_TO_WIN]
	var ok := coins >= COINS_TO_WIN
	_coin_label.add_theme_color_override("font_color", GREEN if ok else INK)
	_check.visible = ok
	var p := clampf((_px - _start_x) / (_finish_x - _start_x), 0.0, 1.0)
	var w: float = _bar_marker.get_meta("w")
	_bar_fill.size.x = (w - 12) * p
	_bar_marker.position.x = _bar_marker.get_meta("x0") + w * p
	if _hint and _px > _region_x[1] + _region_w[1] * 0.3:
		_hint.modulate.a = maxf(_hint.modulate.a - 0.02, 0.0)


## the seller's line, in a bubble above the stand
func _say(text: String) -> void:
	var last := REGIONS.size() - 1
	var tex: Texture2D = _tex(ART + "backdrop/%s.png" % REGIONS[last][0])
	var s := BACK_H / tex.get_height()
	var p := Vector2(_region_x[last] + tex.get_width() * s * SELLER_FRAC.x,
		GROUND_TOP - BACK_H + tex.get_height() * s * SELLER_FRAC.y)
	_bubble = PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.98, 0.91, 0.76)
	sb.border_color = INK
	sb.set_border_width_all(4)
	sb.set_corner_radius_all(18)
	sb.set_content_margin_all(18)
	_bubble.add_theme_stylebox_override("panel", sb)
	var l := _label(40, INK)
	l.text = text
	_bubble.add_child(l)
	_bubble.z_index = 6
	_world.add_child(_bubble)
	var bs := _bubble.get_combined_minimum_size()
	_bubble.position = p - Vector2(bs.x / 2, bs.y)


## end card: win (trophy), not enough coins (wallet), or no lives left (empty heart)
func _show_end() -> void:
	if _end_layer != null:
		return
	var ui := CanvasLayer.new()
	ui.layer = 20
	add_child(ui)
	_end_layer = Control.new()
	_end_layer.set_anchors_preset(Control.PRESET_FULL_RECT)
	ui.add_child(_end_layer)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.3)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	_end_layer.add_child(dim)

	# on the left, so the player and the seller at the stand stay in view
	var card_size := Vector2(900, 357)
	var card_pos := Vector2(70, 150)
	var title := ""
	var line := ""
	if lives <= 0:
		var frame := NinePatchRect.new()
		frame.texture = _tex(ART + "ui/button.png")
		frame.patch_margin_left = 60
		frame.patch_margin_right = 60
		frame.patch_margin_top = 60
		frame.patch_margin_bottom = 60
		frame.position = card_pos
		frame.size = card_size
		_end_layer.add_child(frame)
		var heart := TextureRect.new()
		heart.texture = _tex(ART + "ui/empty.png")
		heart.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		heart.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		heart.position = card_pos + Vector2(50, 60)
		heart.size = Vector2(240, 240)
		_end_layer.add_child(heart)
		title = "נגמרו הלבבות"
		line = "אספת %d מטבעות. נסה שוב!" % coins
	else:
		var card := TextureRect.new()
		card.texture = _tex(ART + ("ui/win.png" if _won else "ui/lose.png"))
		card.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		card.stretch_mode = TextureRect.STRETCH_SCALE
		card.position = card_pos
		card.size = card_size
		_end_layer.add_child(card)
		if _won:
			title = "ניצחת!"
			line = "אספת %d מטבעות\nוקנית נקניקייה בשינווה" % coins
		else:
			title = "חסר כסף"
			line = ("אחי, חסר לך שקל." if coins == COINS_TO_WIN - 1 else "צריך 20 מטבעות לנקניקייה.") + "\nאספת %d מטבעות" % coins
	var t := _label(66, INK)
	t.text = title
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	t.position = card_pos + Vector2(card_size.x * 0.33, 40)
	t.size = Vector2(card_size.x * 0.6, 90)
	_end_layer.add_child(t)
	var l := _label(36, INK)
	l.text = line
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	l.position = card_pos + Vector2(card_size.x * 0.33, 140)
	l.size = Vector2(card_size.x * 0.6, 160)
	_end_layer.add_child(l)

	var mid := card_pos.x + card_size.x / 2
	var retry := _end_button("retry", "שוב")
	retry.position = Vector2(mid + 20, card_pos.y + card_size.y + 30)
	retry.pressed.connect(_retry)
	var home := _end_button("home", "חזרה למעונות")
	home.position = Vector2(mid - 20 - home.size.x, card_pos.y + card_size.y + 30)
	home.pressed.connect(_go_home)
	retry.grab_focus()


func _end_button(icon: String, text: String) -> TextureButton:
	var b := TextureButton.new()
	b.texture_normal = _tex(ART + "ui/button.png")
	b.ignore_texture_size = true
	b.stretch_mode = TextureButton.STRETCH_SCALE
	b.size = Vector2(400, 140)
	var ic := TextureRect.new()
	ic.texture = _tex(ART + "ui/%s.png" % icon)
	ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ic.position = Vector2(26, 26)
	ic.size = Vector2(90, 88)
	ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(ic)
	var l := _label(34, INK)
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.position = Vector2(120, 15)
	l.size = Vector2(255, 110)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(l)
	b.mouse_entered.connect(func(): b.modulate = Color(1.12, 1.12, 1.12))
	b.mouse_exited.connect(func(): b.modulate = Color.WHITE)
	_end_layer.add_child(b)
	return b


## a new run from the start (everything is rebuilt)
func _retry() -> void:
	get_tree().reload_current_scene()


func _go_home() -> void:
	load("res://Scripts/yard/yard_screen.gd").next_spawn = EXIT_SPAWN
	get_tree().change_scene_to_file(EXIT_SCENE)


func _unhandled_input(event: InputEvent) -> void:
	if _end_layer != null and event is InputEventKey and event.pressed and not event.echo:
		if event.keycode in [KEY_ENTER, KEY_KP_ENTER] :
			_retry()
		elif event.keycode == KEY_ESCAPE:
			_go_home()
