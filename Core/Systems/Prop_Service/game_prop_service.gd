extends Node
func spawn_prop_at_position(spawn_item: Item, spawn_position: Vector3) -> void:
	var new_prop := PropInstance.new()
	new_prop.item_resource = spawn_item
	add_child(new_prop)
	new_prop._setup()
	new_prop.global_position = spawn_position
func _ready() -> void:
	PropService.spawn_item_at_position.connect(spawn_prop_at_position)
