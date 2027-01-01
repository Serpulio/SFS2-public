extends Control
@onready var tired: TextureRect = $Tired
@onready var health: TextureRect = $Health
func _process(delta: float) -> void:
		tired.modulate.a = clamp(1.0 - (PS.energy / 100.0), 0.0, 1.0)
		health.modulate.a = clamp(1.0 - (PS.health / 100.0), 0.0, 1.0)
