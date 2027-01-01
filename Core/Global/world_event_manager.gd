extends Node
@warning_ignore("unused_signal")
signal world_event_spawn(world_event_instance: PackedScene)
const WORLD_EVENT_STRANGE_MUSIC = preload("uid://drtsky5sfq0ob")
const WORLD_EVENT_LESS_GRAVITY = preload("uid://t78wred6ffxd")
const WORLD_EVENT_UFO_COMES = preload("uid://b6yg7foer5j7t")
const WORLD_EVENT_UFO_HERE = preload("uid://n0orfrvju1jt")
var events: Array[PackedScene] = [WORLD_EVENT_UFO_HERE, WORLD_EVENT_LESS_GRAVITY, WORLD_EVENT_STRANGE_MUSIC, WORLD_EVENT_UFO_COMES]
func spawn_random_world_event() -> void:
	WorldEventManager.world_event_spawn.emit(events.pick_random())
func debug_cycle() -> void:
	spawn_random_world_event()
	await get_tree().create_timer(randi_range(10, 50)).timeout
	debug_cycle()
func _ready() -> void:
	debug_cycle()
