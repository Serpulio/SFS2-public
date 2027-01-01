extends Node3D

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

const TREEWIND_1: AudioStreamWAV = preload("uid://03bvbdtk4ix5")
const TREEWIND_2: AudioStreamWAV = preload("uid://v7phsqbl8mo4")
const TREEWIND_3: AudioStreamWAV = preload("uid://dw4rrhb2332i")
const TREEWIND_4: AudioStreamWAV = preload("uid://8pd8whnjn4g4")

var random_treewind_sound = [TREEWIND_1, TREEWIND_2, TREEWIND_3, TREEWIND_4]

func play_random_ambiance():
	audio_stream_player_3d.stream = random_treewind_sound.pick_random()
	audio_stream_player_3d.play()

func _main_cycle():
	
	play_random_ambiance()
	
	await get_tree().create_timer(audio_stream_player_3d.stream.get_length() + randi_range(1, 5)).timeout
	
	_main_cycle()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_main_cycle()
