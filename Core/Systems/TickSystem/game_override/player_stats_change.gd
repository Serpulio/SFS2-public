extends Node
func change_player_stats() -> void:
	PS.set_food(-2)
	PS.set_energy(-1)
func _ready() -> void:
	GTS.long_tick.connect(change_player_stats)
