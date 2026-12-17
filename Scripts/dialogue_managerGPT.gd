extends CanvasLayer

@onready var dialog_label: RichTextLabel = $DialogBox/DialogText
@onready var character_name_label = $DialogBox/CharacterName
@onready var options_container = $DialogBox/OptionsContainer
@onready var question_input: LineEdit = $DialogBox/QuestionInput
@onready var ask_button: Button = $DialogBox/AskButton
@onready var chatbot_button: Button = $DialogBox/ChatbotButton
@onready var http: HTTPRequest = $GPTRequest

@onready var password_prompt: Control = $PasswordPrompt
@onready var password_input: LineEdit = $PasswordPrompt/LineEdit
@onready var password_submit: Button = $PasswordPrompt/SubmitButton

@onready var tts_http: HTTPRequest = $TTSRequest
@onready var tts_player: AudioStreamPlayer = $TTSPlayer

const API_URL := "https://emek-ishmael.site/emek-talk.php"
const TTS_URL := "https://emek-ishmael.site/emek-voice.php"
const Secrets = preload("res://Scripts/secrets.gd")
const SECRET_PASSWORD: String = Secrets.SECRET_PASSWORD
var history_log: Array = []
var password_verified := false

func _ready():
	password_prompt.show()
	ask_button.hide()
	$DialogBox.hide()
	GameState.rooms_visited["podol"] = true

	password_submit.connect("pressed", Callable(self, "_on_password_submit"))
	question_input.connect("text_submitted", Callable(self, "_on_question_submitted"))
	ask_button.connect("pressed", Callable(self, "_on_ask_pressed"))
	chatbot_button.connect("pressed", Callable(self, "_on_chatbot_pressed"))
	http.connect("request_completed", Callable(self, "_on_response"))
	tts_http.connect("request_completed", Callable(self, "_on_tts_response"))

func _on_password_submit():
	var entered = password_input.text.strip_edges()
	if entered == SECRET_PASSWORD:
		password_verified = true
		password_prompt.hide()
		$DialogBox.show()
		ask_button.show()
		show_initial_options()
	else:
		password_input.text = ""
		password_input.placeholder_text = "סיסמה שגויה, נסה שוב"

func show_initial_options():
	character_name_label.text = GameState.selected_name + ":"
	dialog_label.clear()
	dialog_label.text = ""
	options_container.hide()
	question_input.hide()
	ask_button.show()
	chatbot_button.show()

func _on_ask_pressed():
	ask_button.hide()
	chatbot_button.hide()
	question_input.show()
	question_input.grab_focus()

func _on_chatbot_pressed():
	dialog_label.text = "🤖 האפשרות הזאת תפתח בהמשך"

func _on_question_submitted(text: String):
	if not password_verified:
		dialog_label.text = "צריך להזין סיסמה קודם 🛑"
		return
	if text.strip_edges() == "":
		return

	dialog_label.clear()
	dialog_label.text = "חושבת רגע..."
	save_to_history("שאלה", text)
	send_gpt_request(text)

func send_gpt_request(question: String):
	var body = {
		"question": question,
		"player_name": GameState.selected_name
	}
	var json_body = JSON.stringify(body)
	var headers = [
		"Content-Type: application/json",
		"X-Secret-Pass: %s" % SECRET_PASSWORD
	]
	http.request(API_URL, headers, HTTPClient.METHOD_POST, json_body)

func _on_response(result: int, response_code: int, headers: Array, body: PackedByteArray):
	var json_string = body.get_string_from_utf8()
	print("GPT Response Code:", response_code)
	print("Raw Body:", json_string)

	var json = JSON.parse_string(json_string)
	if json == null or not json.has("choices"):
		dialog_label.clear()
		dialog_label.append_text("שגיאה בתשובה 🤯 (ראה קונסול)")
		return

	var reply = json["choices"][0]["message"]["content"]
	dialog_label.clear()
	dialog_label.append_text(reply)
	dialog_label.scroll_to_line(dialog_label.get_line_count() - 1)
	save_to_history("תשובה", reply)

	request_tts(reply)

func request_tts(text: String):
	var body = { "text": text }
	var json_body = JSON.stringify(body)
	var headers = [
		"Content-Type: application/json",
		"X-Secret-Pass: %s" % SECRET_PASSWORD
	]

	print("==================== TTS DEBUG ====================")
	print("🔹 Sending to:", TTS_URL)
	print("🔹 Headers:", headers)
	print("🔹 Body:", body)
	print("===================================================")

	var err = tts_http.request(TTS_URL, headers, HTTPClient.METHOD_POST, json_body)
	if err != OK:
		print("❌ TTS Request Error:", err)

func _on_tts_response(result: int, response_code: int, headers: Array, body: PackedByteArray):
	print("==================== TTS DEBUG ====================")
	print("🎧 TTS Response Code:", response_code)

	if result != OK or response_code != 200:
		print("❌ TTS ERROR:", body.get_string_from_utf8())
		return

	# בגודות 4.4 אפשר ליצור AudioStreamMP3 ישירות מהבאפר
	var stream = AudioStreamMP3.new()
	stream.data = body  # מעביר ישירות את הבאפר שהגיע מהשרת
	
	# מגדיר את הסטרים ומפעיל אותו
	tts_player.stream = stream
	tts_player.play()
	
	# לחלופין, אם יש בעיות, אפשר גם לשמור לקובץ ואז לטעון
	# אבל ננסה קודם את הדרך הישירה שעובדת ב-4.4
	
	print("🔊 מפעיל את הקול")

func save_to_history(type: String, text: String):
	history_log.append({ "type": type, "text": text })
	if history_log.size() > 6:
		history_log = history_log.slice(history_log.size() - 6, 6)

func _on_chatbot_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main.tscn")
