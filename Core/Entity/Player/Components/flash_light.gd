extends SpotLight3D
func _on_player_change_flashlight() -> void:
	var change_light_tween: Tween = create_tween()
	if light_energy > 0:
		change_light_tween.tween_property(self, "light_energy", 0.0, 0.5)
	else:
		change_light_tween.tween_property(self, "light_energy", 5.0, 0.5)
	await change_light_tween.finished
