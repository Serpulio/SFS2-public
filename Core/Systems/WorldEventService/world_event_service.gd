extends Node
func spawn_event(to_spawn_event: PackedScene) -> void:
	if !to_spawn_event.can_instantiate():
		return
	var new_world_event:Node3D = to_spawn_event.instantiate()
	add_child(new_world_event)
func _ready() -> void:
	WorldEventManager.world_event_spawn.connect(spawn_event)
