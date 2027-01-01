extends Control
@export var save_name: String
@onready var button_save: Button = %ButtonSave
@onready var button_load: Button = %ButtonLoad
@onready var save_on: AudioStreamPlayer = %SaveOn
@onready var save_off: AudioStreamPlayer = %SaveOff
@onready var save_hover: AudioStreamPlayer = %SaveHover
func _ready() -> void:
	%LineEdit.text = save_name
	button_save.button_down.connect(save_on.play)
	button_load.button_down.connect(save_off.play)
	button_save.mouse_entered.connect(save_hover.play)
	button_load.mouse_entered.connect(save_hover.play)
	button_save.pressed.connect(func() -> void:
		SaveSystem.game_data_save(save_name + ".tres")
	)
	button_load.pressed.connect(func() -> void:
		SaveSystem.game_data_load(save_name + ".tres")
	)
