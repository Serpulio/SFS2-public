extends GridContainer

const SPAWN_PROP_INSTANCE = preload("uid://c8nfi0cvpyy5o")
const DEBUG_PROPS_DB = preload("uid://d21ay1ybmu672")

func setup() -> void:
	for child in get_children():
		child.free()

	for item in DEBUG_PROPS_DB.ItemData:
		var new_child := SPAWN_PROP_INSTANCE.instantiate()
		new_child.set_item(item)
		new_child.setup()
		add_child(new_child)

func _ready() -> void:
	setup()
