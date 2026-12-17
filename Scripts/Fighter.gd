extends Node2D
## One fighter in the fight mini-game (battle_scene). The same script runs the player and the
## computer opponent (AI). Fighters always face each other.
##
## Player keys: A/D or Left/Right to move, Space to kick, W or Up to jump-kick
## (with a direction held, the jump-kick also leaps forward).
##
## Hits are decided by distance: a kick lands when the opponent is within attack_range
## (centre to centre). The old HitBox Area2D sat off the body (offset to the lower right),
## so it is no longer used for hits.

signal died(fighter)

const SCREEN_MARGIN := 110.0

@export var attack_range := 230.0   ## centre-to-centre distance at which a kick lands
@export var kick_damage := 10
@export var jump_kick_damage := 15

var _is_player_controlled := false
var sprite: AnimatedSprite2D
var _health_bar = null
var health := 100
var _opponent: Node2D = null
var move_direction := 0
var is_attacking := false
var jump_pressed := false
var is_jumping := false
var can_move := true
var is_dead := false
var kick_sound: AudioStreamPlayer
var hit_sound: AudioStreamPlayer
var jumpkick_sound: AudioStreamPlayer
var move_speed := 260.0

# AI
var ai_state := "idle"
var ai_timer := 0.0        ## time until the next decision
var _attack_cd := 0.0      ## time until the AI may attack again
var ai_speed := 230.0


func _ready():
	sprite = $AnimatedSprite2D
	if not sprite:
		push_error("AnimatedSprite2D לא נמצא!")
		return

	await get_tree().process_frame  # wait one frame so sprite_frames is loaded

	kick_sound = _make_sound(preload("res://Assets/Sounds/kick.mp3"))
	hit_sound = _make_sound(preload("res://Assets/Sounds/hit.mp3"))
	jumpkick_sound = _make_sound(preload("res://Assets/Sounds/kick.mp3"))

	if not sprite.sprite_frames:
		push_error("SpriteFrames לא נטען עדיין!")
		return
	sprite.play("idle")
	sprite.animation_finished.connect(_on_animation_finished)
	ai_timer = randf_range(0.2, 0.6)


func _make_sound(stream: AudioStream) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.stream = stream
	add_child(p)
	return p


func set_can_move(value: bool) -> void:
	can_move = value

func set_is_player_controlled(value: bool) -> void:
	_is_player_controlled = value

func is_player_controlled() -> bool:
	return _is_player_controlled

func set_health_bar(bar):
	_health_bar = bar

func set_opponent(opponent: Node2D) -> void:
	_opponent = opponent


func _fight_over() -> bool:
	return is_dead or _opponent == null or _opponent.is_dead


func _process(delta):
	if not sprite or not sprite.sprite_frames or is_dead:
		return

	if _opponent:
		sprite.flip_h = _opponent.global_position.x < global_position.x

	if _fight_over():
		if not is_attacking and not is_jumping:
			_play("idle")
		return

	if _is_player_controlled:
		if not is_attacking and not is_jumping and can_move:
			var dir := move_direction
			if Input.is_key_pressed(KEY_LEFT):
				dir = -1
			elif Input.is_key_pressed(KEY_RIGHT):
				dir = 1
			if dir != 0:
				position.x += dir * move_speed * delta
				_play("run")
			else:
				_play("idle")
	else:
		handle_ai(delta)

	position.x = clamp(position.x, SCREEN_MARGIN, get_viewport_rect().size.x - SCREEN_MARGIN)


func _play(anim: String) -> void:
	if sprite.animation != anim or not sprite.is_playing():
		sprite.play(anim)


func _unhandled_input(event):
	if not _is_player_controlled or not (event is InputEventKey) or event.echo:
		return
	if _fight_over():
		return

	if event.pressed:
		match event.keycode:
			KEY_A:
				move_direction = -1
			KEY_D:
				move_direction = 1
			KEY_W, KEY_UP:
				if not jump_pressed:
					jump_pressed = true
					if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
						jump_kick(-1)
					elif Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
						jump_kick(1)
					else:
						jump_kick()
			KEY_SPACE:
				attack()
	else:
		if (event.keycode == KEY_A and move_direction == -1) or (event.keycode == KEY_D and move_direction == 1):
			move_direction = 0
		elif event.keycode in [KEY_W, KEY_UP]:
			jump_pressed = false


## A kick lands when the opponent is close enough (fighters always face each other).
func check_hit(damage: int) -> void:
	if _fight_over():
		return
	var dx: float = abs(_opponent.global_position.x - global_position.x)
	if dx <= attack_range:
		_opponent.take_damage(damage, self)


func jump_kick(dir := 0):
	if is_attacking or is_jumping or _fight_over():
		return
	is_attacking = true
	is_jumping = true
	can_move = false

	var jump_h := -80.0
	if dir != 0:
		jump_h *= 1.5
		position.x += dir * 100.0

	var original_y := position.y
	position.y = clamp(original_y + jump_h, 100.0, original_y)

	if jumpkick_sound:
		jumpkick_sound.play()

	sprite.play("jump_kick")
	await get_tree().create_timer(0.15).timeout
	check_hit(jump_kick_damage)
	await sprite.animation_finished
	sprite.stop()

	var tween := create_tween()
	tween.tween_property(self, "position:y", original_y, 0.4)
	await tween.finished

	is_attacking = false
	is_jumping = false
	can_move = true
	if not is_dead:
		sprite.play("idle")


func attack():
	if is_attacking or is_jumping or _fight_over():
		return
	is_attacking = true
	can_move = false
	kick_sound.play()
	sprite.play("kick")
	await get_tree().create_timer(0.15).timeout
	check_hit(kick_damage)


func _on_animation_finished():
	if sprite.animation == "kick" and is_attacking:
		is_attacking = false
		can_move = true
		if not is_jumping and not is_dead:
			sprite.play("idle")


func take_damage(amount: int, attacker: Node2D = null):
	if is_dead:
		return
	health = clamp(health - amount, 0, 100)
	if hit_sound:
		hit_sound.play()
	if _health_bar:
		_health_bar.value = health

	# small knock-back away from the attacker
	if attacker:
		var away: float = sign(global_position.x - attacker.global_position.x)
		var tw := create_tween()
		tw.tween_property(self, "position:x", position.x + away * 45.0, 0.12)

	# the AI sometimes backs off after being hit
	if not _is_player_controlled and randf() < 0.35:
		ai_state = "retreat"
		ai_timer = randf_range(0.3, 0.6)

	# "Finish him" once, under 10 health
	if health <= 10 and health > 0 and not has_meta("finish_played"):
		set_meta("finish_played", true)
		_make_sound(preload("res://Assets/Sounds/finish-him.mp3")).play()

	if health <= 0:
		_make_sound(preload("res://Assets/Sounds/scream.mp3")).play()
		die()


func die():
	if is_dead:
		return
	is_dead = true
	is_attacking = false
	sprite.play("death")
	await get_tree().create_timer(1.0).timeout
	_make_sound(preload("res://Assets/Sounds/fatality.mp3")).play()
	died.emit(self)


## Computer opponent. A decision is made every 0.4-1.0 s; between decisions the chosen
## state keeps running every frame (the old version moved for a single frame per decision,
## so the opponent hardly moved and never got close enough to attack).
func handle_ai(delta):
	if is_attacking or is_jumping or not can_move:
		return

	ai_timer -= delta
	_attack_cd -= delta
	var dx: float = _opponent.global_position.x - global_position.x
	var dist: float = abs(dx)
	var dir: float = sign(dx)

	if ai_timer <= 0.0:
		ai_timer = randf_range(0.4, 1.0)
		var r := randf()
		if dist > attack_range:
			ai_state = "jump_in" if (dist < 420.0 and r < 0.15) else "approach"
		elif health < 30 and r < 0.3:
			ai_state = "retreat"
		elif r < 0.6:
			ai_state = "attack"
		elif r < 0.8:
			ai_state = "wait"
		else:
			ai_state = "retreat"

	match ai_state:
		"approach":
			if dist > attack_range * 0.8:
				position.x += dir * ai_speed * delta
				_play("run")
			else:
				ai_state = "attack"
		"retreat":
			position.x -= dir * ai_speed * 0.8 * delta
			_play("run")
		"attack":
			if dist > attack_range:
				position.x += dir * ai_speed * delta
				_play("run")
			elif _attack_cd <= 0.0:
				_attack_cd = randf_range(0.6, 1.3)
				ai_state = "wait"
				if randf() < 0.75:
					attack()
				else:
					jump_kick(int(dir))
			else:
				_play("idle")
		"jump_in":
			ai_state = "wait"
			_attack_cd = randf_range(0.6, 1.0)
			jump_kick(int(dir))
		_:
			_play("idle")
