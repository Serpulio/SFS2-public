@icon("res://Content/Other/Theme/Icons/ItemIcons/package_2_24dp_FF7C00_FILL0_wght400_GRAD0_opsz24.svg")
class_name PropInstance
extends Node3D
@export var item_resource: Item
func _check_item_data() -> bool:
	var is_valid: bool = true
	if !item_resource.description:
		print("Item has no description")
		is_valid = false
	if !item_resource.model:
		print("Item has no model")
		is_valid = false
	if !item_resource.name:
		print("Item has no Name")
		is_valid = false
	return is_valid
func _setup() -> void:
	if !_check_item_data():
		print(name + " is INVALID")
		return
	if !item_resource.model.can_instantiate():
		print("Model Can not instantiate")
	@warning_ignore("untyped_declaration")
	var prop_model = item_resource.model.instantiate()
	if item_resource.item_script != null:
		prop_model.get_child(0).set_script(item_resource.item_script)
	else:
		Krill.come("Havent Script", Krill.Prown.DEVELOPER, 1)
	add_child(prop_model)
func _get_model_position() -> Vector3:
	if get_child_count() < 1:
		return global_position
	var model := get_child(0).get_child(0)
	if model is Node3D:
		return model.global_position
	return Vector3.ZERO
func _get_model_rotation() -> Vector3:
	if get_child_count() < 1:
		return global_rotation
	var model := get_child(0).get_child(0)
	if model is Node3D:
		return model.global_rotation
	return Vector3.ZERO
