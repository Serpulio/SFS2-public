extends Node
signal update_player_stats
@warning_ignore("unused_signal")#this is used signal tf
signal player_raycast_spawan_item(spawn_item: Item)
signal update_player_transform
signal set_player_transform(new: Transform3D)
var health: int = 100
var food: int = 100
var energy: int = 100
var money: int = 0
var player_transform: Transform3D
func get_current_player_transform() -> Transform3D:
	update_player_transform.emit()
	return player_transform
func set_current_player_transform(new_pos: Transform3D) -> void:
	set_player_transform.emit(new_pos)
func set_health(value: int) -> void:
	PS.health = clamp(PS.health + value, 0, 100) 
	update_player_stats.emit()
func set_food(value: int) -> void:
	PS.food = clamp(PS.food + value, 0, 100)
	update_player_stats.emit()
func set_energy(value: int) -> void:
	PS.energy = clamp(PS.energy + value, 0, 100)
	update_player_stats.emit()
func set_money(value: int) -> void:
	PS.money = clamp(PS.money + value, 0, 1000000000)
	update_player_stats.emit()
