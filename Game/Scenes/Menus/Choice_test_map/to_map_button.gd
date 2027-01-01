extends Button
@export var select_map: PackedScene
@onready var audio_stream_player: AudioStreamPlayer = $"../AudioStreamPlayer"
func _pressed() -> void:
	if !select_map:
		return
	get_tree().change_scene_to_packed(select_map)
func _ready() -> void:
	mouse_entered.connect(audio_stream_player.play)
	if !select_map:
		print(name + "Has no Select Scene")
