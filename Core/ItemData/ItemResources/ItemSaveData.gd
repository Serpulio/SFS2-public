@icon("res://Content/Other/Theme/Icons/ItemIcons/save_24dp_FF7C00_FILL0_wght400_GRAD0_opsz24.svg")
class_name ItemSaveData
extends Resource
@export var SaveItemData: Array[SaveItem] = []
@export var PlayerTransform: Transform3D
func _clear_data() -> void:
	SaveItemData.clear()
func _add_item_to_save(data: PropInstance) -> void:
	var to_save_item: SaveItem = SaveItem.new()
	to_save_item.position = data._get_model_position()
	to_save_item.rotation = data._get_model_rotation()
	to_save_item.item = data.item_resource
	SaveItemData.append(to_save_item)
