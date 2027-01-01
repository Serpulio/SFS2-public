extends TextureButton

@export var item_inst: Item

func set_item(item_new: Item) -> void:
	if item_new == null:
		return
	item_inst = item_new

func setup() -> void:
	if item_inst.icon != null:
		$MarginContainer/TextureRect.texture = item_inst.icon
	if item_inst.name != null:
		$MarginContainer/Label.text = item_inst.name

func spawn_request() -> void:
	PS.player_raycast_spawan_item.emit(item_inst)

func _ready() -> void:
	pressed.connect(spawn_request)
