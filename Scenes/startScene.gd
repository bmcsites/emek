extends Node2D

@onready var music_player = $MusicPlayer
@onready var lyrics_label = $LyricsLabel

var lyrics = []
var current_index = 0

func _ready():
	load_lyrics("res://Assets/start/lyrics.json")
	music_player.play()
	current_index = 0
	lyrics_label.text = ""
	set_process(true)
	_add_continue_button()


## "המשך" next to "התחלה" when there is a saved game
func _add_continue_button() -> void:
	if not GameState.has_save():
		return
	var start: Button = $NextButton
	var b := start.duplicate() as Button
	b.name = "ContinueButton"
	b.text = "המשך"
	add_child(b)
	# continue on the right (Hebrew reads right to left), start on the left
	var w := start.size.x
	b.position = start.position + Vector2(w * 0.5 + 30, 0)
	start.position -= Vector2(w * 0.5 + 30, 0)
	for c in b.pressed.get_connections():
		b.pressed.disconnect(c.callable)
	b.pressed.connect(func(): GameState.load_game())

func load_lyrics(path: String):
	var file = FileAccess.open(path, FileAccess.READ)
	var text = file.get_as_text()
	lyrics = JSON.parse_string(text)

func _process(delta):
	if current_index >= lyrics.size():
		return
	
	var current_time = music_player.get_playback_position()
	var next_lyric = lyrics[current_index]
	
	if current_time >= next_lyric["time"]:
		lyrics_label.text = next_lyric["text"]
		current_index += 1


func _on_next_button_pressed() -> void:
	GameState.new_game()
	get_tree().change_scene_to_file("res://Scenes/introMovie.tscn")
