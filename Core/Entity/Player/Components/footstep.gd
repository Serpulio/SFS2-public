extends AudioStreamPlayer3D
const CONCRETE_1 = preload("uid://d2amf82l5s5av")
const CONCRETE_2 = preload("uid://5vfsqwddlxrm")
const CONCRETE_3 = preload("uid://bqcq8hs1r64b4")
const CONCRETE_4 = preload("uid://djj5528pfu220")
var array: Array = [CONCRETE_1, CONCRETE_2, CONCRETE_3, CONCRETE_4]
# TODO here better way to do this
# like use the random sound lmfao
func play_walk() -> void:
	stream = array.pick_random()
	play()
