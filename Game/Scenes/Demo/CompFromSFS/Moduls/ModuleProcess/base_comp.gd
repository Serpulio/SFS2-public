#This is from SIgnal From Space 1
#All rights reserved Serpulio
extends Node3D
@export var current_signal: GameSignal
@onready var audio_player: AudioStreamPlayer3D = $Audio/AudioStreamPlayer3Dd
func active(action: String, value: float) -> void:
	if !current_signal:
		return
	audio_player.stream =  current_signal.audio
	audio_player.play()
