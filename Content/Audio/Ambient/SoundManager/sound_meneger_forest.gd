extends Node

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

const BUZZ_1: AudioStreamWAV = preload("uid://lnad4y6jummy")
const BUZZ_: AudioStreamWAV = preload("uid://beotec7eugkhg")
const BUZZ_3: AudioStreamWAV = preload("uid://bns0bitwu4hid")
const BUZZ_4: AudioStreamWAV = preload("uid://dbobgcsm46j6m")
const CHICKA_1: AudioStreamWAV = preload("uid://cxdylyyfsadd0")
const CHICKA_2: AudioStreamWAV = preload("uid://bndj44vto66kp")
const CHICKA_3: AudioStreamWAV = preload("uid://b14g22p04ckyk")
const CHIRP_1: AudioStreamWAV = preload("uid://dvjoqocsaa8mi")
const CHIRP_2: AudioStreamWAV = preload("uid://dw3c06rem3ps6")
const CHIRP_3: AudioStreamWAV = preload("uid://dpkwejv1aa32v")
const CRIK_1: AudioStreamWAV = preload("uid://c1ycau6pi71oq")
const CRIK_2: AudioStreamWAV = preload("uid://dkbep3ceh3ubr")
const CRIK_3: AudioStreamWAV = preload("uid://b0sx26bwil04e")
const DIST_BIRDS_1: AudioStreamWAV = preload("uid://8cd0wehisnk3")
const DIST_BIRDS_2: AudioStreamWAV = preload("uid://dsh1bybs4sbsu")
const DIST_BIRDS_3: AudioStreamWAV = preload("uid://dajtgelcc42pd")
const DIST_BIRDS_4: AudioStreamWAV = preload("uid://bx6t3pr7oavc2")
const DIST_BIRDS_5: AudioStreamWAV = preload("uid://bpe3c07bkyfe6")
const DIST_BIRDS_6: AudioStreamWAV = preload("uid://cga1ahjx04qfx")
const FLIT_1: AudioStreamWAV = preload("uid://b6cpcian214mn")
const PECKR_1: AudioStreamWAV = preload("uid://2pydcwnvj7o0")
const PECKR_2: AudioStreamWAV = preload("uid://coax4bug61da7")
const SQUEEK_1: AudioStreamWAV = preload("uid://loatmxdilqxw")
const SQUEEK_2: AudioStreamWAV = preload("uid://xmrh6jm3vlkl")
const SQUEEK_3: AudioStreamWAV = preload("uid://cbhc21om4rmci")

var random_forest_sound: Array[AudioStreamWAV] = [
	BUZZ_1, BUZZ_, BUZZ_3, BUZZ_4,
	CHICKA_1, CHICKA_2, CHICKA_3,
	CHIRP_1, CHIRP_2, CHIRP_3,
	CRIK_1, CRIK_2, CRIK_3,
	DIST_BIRDS_1, DIST_BIRDS_2, DIST_BIRDS_3, DIST_BIRDS_4, DIST_BIRDS_5, DIST_BIRDS_6,
	FLIT_1,
	PECKR_1, PECKR_2,
	SQUEEK_1, SQUEEK_2, SQUEEK_3
]

func play_random_ambiance():
	audio_stream_player_3d.stream = random_forest_sound.pick_random()
	audio_stream_player_3d.play()
	
	

func _main_cycle():
	
	play_random_ambiance()
	
	await get_tree().create_timer(audio_stream_player_3d.stream.get_length() + randi_range(1, 10)).timeout
	
	_main_cycle()
	

func _ready() -> void:
	
	_main_cycle()
