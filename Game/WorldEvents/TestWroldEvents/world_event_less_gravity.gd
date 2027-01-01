extends Node3D
func end() -> void:
	if OS.is_debug_build():
		Krill.come("Less Phisics Event Ended!", Krill.Prown.DEVELOPER)
	PhysicsServer3D.area_set_param(get_viewport().find_world_3d().space, PhysicsServer3D.AREA_PARAM_GRAVITY, 9.8)
	queue_free()
func start_doing() -> void:
	if OS.is_debug_build():
		Krill.come("Less Phisics Event Started!", Krill.Prown.DEVELOPER)
	PhysicsServer3D.area_set_param(get_viewport().find_world_3d().space, PhysicsServer3D.AREA_PARAM_GRAVITY, 3.0)
func _ready() -> void:
	start_doing()
	$Timer.timeout.connect(end)
