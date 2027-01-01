extends Node3D

@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D

const rnd1 = preload("uid://cd8iw5kbpb2eh")
const rnd2 = preload("uid://c4db4kkbu0xh0")
const rnd3 = preload("uid://dxl7tlph1u3pu")
const rnd4 = preload("uid://bh52bl8nr2huw")
const rnd5 = preload("uid://rdjslogd0op6")
const rnd6 = preload("uid://b7i6ru5ose18q")
const rnd7 = preload("uid://c5k7dvjnl0obj")
const rnd8 = preload("uid://hxcu68e8xj7w")
const rnd9 = preload("uid://bskcryl2mi4pa")
const rnd10 = preload("uid://tfwld6unhfox")
const rnd11 = preload("uid://dc4hvlyf3x00s")
const rnd12 = preload("uid://da7knbrynpspd")
const rnd13 = preload("uid://bp7ucgrkdqne7")
const rnd14 = preload("uid://bcnsltchi6k5s")
const rnd15 = preload("uid://csjlk8xw0hpko")
const rnd16 = preload("uid://70kwq28j05yx")


var random_scream_sound = [rnd1, rnd2, rnd3, rnd4, rnd5,
 rnd6, rnd7, rnd8, rnd9, rnd10, rnd11, rnd12,
 rnd13, rnd14, rnd15, rnd16]

func play_random_ambiance():
	audio_stream_player_3d.stream = random_scream_sound.pick_random()
	audio_stream_player_3d.play()

func _main_cycle():
	
	play_random_ambiance()
	
	await get_tree().create_timer(audio_stream_player_3d.stream.get_length() + randi_range(10, 55)).timeout
	
	_main_cycle()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_main_cycle()
