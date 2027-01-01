#This is from SIgnal From Space 1
#All rights reserved Serpulio
extends Node3D
@export var current_signal: GameSignal
@onready var comp_texure: TextureRect = $Gui/SubViewport/Control/MainUi/Right/Panel/VBoxRight/MarginContainetRightUp/Panel/MarginContainer/TextureRect
@onready var comp_text: Label = $Gui/SubViewport/Control/MainUi/Right/Panel/VBoxRight/MarginContainerRightDown/Panel/MarginContainer/VBoxContainer/SignalText
var player: Node3D
@onready var audio_player: AudioStreamPlayer3D = $Audio/AudioStreamPlayer3D
#region Actioins
func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
func update_ui() -> void:
	if !current_signal:
		comp_texure.texture = null
		comp_text.text = "not found"
func play_signal() -> void:
	if !current_signal or !current_signal.audio:return
	comp_texure.texture = current_signal.imeg
	comp_text.text = current_signal.text
	comp_texure.material.set_shader_parameter("cutoff", 0.0)
	var tween: Tween = create_tween()
	#TODO make something
	tween.tween_method(func(val)->void: comp_texure.material.set_shader_parameter("cutoff", val), 0.0, 1.0, current_signal.audio.get_length())
	audio_player.stream =  current_signal.audio
	audio_player.play()
func delete_signal() -> void:
	if !current_signal:return
	audio_player.stop()
	current_signal = null
	update_ui()
func cell_signal() -> void:
	if !current_signal:
		return
	if player:
		player.dice += current_signal.price
		delete_signal()
	else:
		push_error("Player not found!")
#endregion
func active(action: String, value: float) -> void:
	match action:
		"play_signal": 
			play_signal()
		"delete_signal":
			delete_signal()
		"sell_signal":
			cell_signal()
		_:
			print("Unknown Action: ", action)
