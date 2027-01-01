extends Node3D
func end() -> void:
	if OS.is_debug_build():
		Krill.come("UFO Event Ended!", Krill.Prown.DEVELOPER)
	queue_free()
func start_doing() -> void:
	if OS.is_debug_build():
		Krill.come("UFO Event Started!", Krill.Prown.DEVELOPER)
func _ready() -> void:
	start_doing()
	$Timer.timeout.connect(end)
