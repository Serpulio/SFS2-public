extends VBoxContainer
@onready var button_2: Button = $Button2
@onready var button_3: Button = $Button3
@onready var button_8: Button = $Button8
@onready var button_6: Button = $Button6
@onready var button_4: Button = $Button4
@onready var button_5: Button = $Button5
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
const PROT_MAIN = preload("uid://bh8r32dcvto0a")
const CHOICE_TEST_MAP = preload("uid://dgx8rtk1lrdes")
func debug_choice_scene() -> void:
	get_tree().change_scene_to_packed(CHOICE_TEST_MAP)
func start_game() -> void:
	get_tree().change_scene_to_packed(PROT_MAIN)
func quit_btn() -> void:
	get_tree().quit()
func _ready() -> void:
	button_2.mouse_entered.connect(audio_stream_player.play)
	button_3.mouse_entered.connect(audio_stream_player.play)
	button_8.mouse_entered.connect(audio_stream_player.play)
	button_6.mouse_entered.connect(audio_stream_player.play)
	button_4.mouse_entered.connect(audio_stream_player.play)
	button_5.mouse_entered.connect(audio_stream_player.play)
	button_2.pressed.connect(start_game)
	button_3.pressed.connect(quit_btn)
	if OS.is_debug_build():
		button_5.pressed.connect(debug_choice_scene)
	else:
		button_5.free()
