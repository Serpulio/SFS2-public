extends Node
var drinks: int = 3
@onready var omni_light_3d: OmniLight3D = %OmniLight3D
func _ready() -> void:
	omni_light_3d.light_color = Color(randf_range(0.0, 1.0), randf_range(0.0, 1.0), randf_range(0.0, 1.0), 1.0)
func active() -> void:
	omni_light_3d.light_color = Color(randf_range(0.0, 1.0), randf_range(0.0, 1.0), randf_range(0.0, 1.0), 1.0)
	if OS.is_debug_build():
		Krill.come("The " + name + " is Drinked, drinks: " + str(drinks), Krill.Prown.DEVELOPER)
	if drinks > 1:
		drinks -= 1
		PS.set_food(+2)
		PS.set_energy(+1)
	else:
		get_parent().get_parent().free()
