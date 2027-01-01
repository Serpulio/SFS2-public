extends Node
func active() -> void:
	if OS.is_debug_build():
		Krill.come(name + " is eated", Krill.Prown.DEVELOPER)
	PS.set_food(+15)
	get_parent().get_parent().free()
