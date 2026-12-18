extends Node
## Background music for the outside screens (autoload "OutsideMusic").
## Each character first hears its own song once, then the other songs, then it all repeats.
## The music keeps playing when moving between outside screens; it pauses in rooms,
## mini-games and the fight, and goes on from the same place when the player is outside again.

const OUTSIDE_SCENES := [
	"res://Scenes/yard/gate.tscn",
	"res://Scenes/yard/cort.tscn",
	"res://Scenes/yard/club.tscn",
	"res://Scenes/yard/building_row_1.tscn",
	"res://Scenes/yard/building_row_2.tscn",
]
const SONGS := {
	"poti": "res://Assets/music/outside/funny-outside.mp3",
	"matos": "res://Assets/music/outside/chill-outside.mp3",
	"tziki": "res://Assets/music/outside/groovy-outside.mp3",
}
const ORDER := ["poti", "matos", "tziki"]
const FADE_TIME := 0.4
const VOLUME_DB := -6.0

var _player: AudioStreamPlayer
var _playlist: Array[String] = []
var _index := 0
var _character := ""       ## the character the playlist was made for
var _scene: Node = null    ## the scene seen last frame
var _outside := false
var _tween: Tween


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_player = AudioStreamPlayer.new()
	_player.volume_db = VOLUME_DB
	add_child(_player)
	_player.finished.connect(_next_song)


func _process(_delta: float) -> void:
	var scene := get_tree().current_scene
	if scene == _scene:
		# F2 or another change of character while outside: start that character's song
		if _outside and _character != _current_character():
			_start_playlist()
		return
	_scene = scene
	var outside := scene != null and scene.scene_file_path in OUTSIDE_SCENES
	if outside == _outside:
		return
	_outside = outside
	if outside:
		_go_outside()
	else:
		_fade_out()


func _current_character() -> String:
	var id: String = get_node("/root/GameState").selected_name_eng
	return id if SONGS.has(id) else "matos"


func _go_outside() -> void:
	if _character != _current_character() or _player.stream == null:
		_start_playlist()
		return
	# same character: go on from where the song stopped
	_player.stream_paused = false
	if not _player.playing:
		_player.play(_player.get_playback_position())
	_fade_in()


## own song first, then the others
func _start_playlist() -> void:
	_character = _current_character()
	_playlist.clear()
	_playlist.append(SONGS[_character])
	for id in ORDER:
		if id != _character:
			_playlist.append(SONGS[id])
	_index = 0
	_play_current()
	_fade_in()


func _play_current() -> void:
	_player.stream = load(_playlist[_index])
	_player.stream_paused = false
	_player.play()


func _next_song() -> void:
	if not _outside:
		return
	_index = (_index + 1) % _playlist.size()
	_play_current()


func _fade_in() -> void:
	if _tween:
		_tween.kill()
	_player.volume_db = -40.0
	_tween = create_tween()
	_tween.tween_property(_player, "volume_db", VOLUME_DB, FADE_TIME)


func _fade_out() -> void:
	if _tween:
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(_player, "volume_db", -40.0, FADE_TIME)
	_tween.tween_callback(func(): _player.stream_paused = true)
