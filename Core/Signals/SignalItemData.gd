extends Resource
class_name  SignalItemData
@export var items: Array[Resource] = []
func get_random_item() -> Resource:
	if items.is_empty():
		push_warning("Base Lost!")
		return null
	return items.pick_random() 
