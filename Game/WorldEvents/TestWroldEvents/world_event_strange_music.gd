extends Node3D
func end() -> void:
	if OS.is_debug_build():
		Krill.come("Strange Musik Event Ended!", Krill.Prown.DEVELOPER)
	queue_free()
func start_doing() -> void:
	if OS.is_debug_build():
		Krill.come("Strange Musik Event Started!", Krill.Prown.DEVELOPER)
	while true:
		var delay: float = randf_range(0.0625, 0.25)
		$AudioStreamPlayer3D.set_tone(440*randi_range(1, 12), delay)
		await get_tree().create_timer(delay).timeout
func _ready() -> void:
	start_doing()
	$Timer.timeout.connect(end)
