extends Label
func _ready() -> void:
	text = "Game V" + ProjectSettings.get_setting("application/config/version")
