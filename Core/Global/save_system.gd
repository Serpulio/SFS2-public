extends Node
const saves_dir: String = "user://sfs2/saves/" 
const test_path: String = "test/"
func game_data_save(save_name: String = "test.tres") -> void:
	var item_save_data := ItemSaveData.new()
	var to_save_path: String = saves_dir + test_path
	item_save_data = get_save_data()
	#DirAccess.remove_absolute(to_save_path) dangerus
	DirAccess.make_dir_recursive_absolute(to_save_path)
	ResourceSaver.save(item_save_data, to_save_path+save_name)
	Krill.come(save_name + " data Saved", Krill.Prown.SUCCESS)
	if OS.is_debug_build():
		Krill.come("Data saved: " + str(item_save_data.SaveItemData.size()) + " items", Krill.Prown.DEVELOPER)
func game_data_load(save_name: String = "test.tres") -> void:
	var to_load_path: String = saves_dir + test_path
	if not FileAccess.file_exists(to_load_path+save_name):
		Krill.come("Save file does not exist!", Krill.Prown.WARNING)
		return
		#TODO this is the shit
	var to_load_data := ResourceLoader.load(to_load_path+save_name) as ItemSaveData
	if not to_load_data:
		Krill.come("Cannot load save data!", Krill.Prown.WARNING)
		return
	PS.set_current_player_transform(to_load_data.PlayerTransform)
	set_props(to_load_data.SaveItemData)
	Krill.come(save_name + " data Load", Krill.Prown.SUCCESS)

func set_props(to_set_data: Array[SaveItem]) -> void:
	var props: Node = get_tree().current_scene.get_node("GameObjects/Props")
	for child in props.get_children():
		child.free()
	for save_item in to_set_data:
		var load_node: PropInstance = PropInstance.new()
		load_node.item_resource = save_item.item
		props.add_child(load_node)
		load_node._setup()
		if load_node.get_child_count() < 1:
			load_node.queue_free()
			continue
		load_node.get_child(0).get_child(0).global_position = save_item.position
		load_node.get_child(0).get_child(0).global_rotation = save_item.rotation
func get_save_data() -> ItemSaveData:
	var to_save_data: Array[PropInstance] = get_props()
	var item_save_data := ItemSaveData.new()
	
	for to_save_item in to_save_data:
		item_save_data._add_item_to_save(to_save_item)
	
	item_save_data.PlayerTransform = PS.get_current_player_transform()
	
	return item_save_data
func get_props() -> Array[PropInstance]:
		var props: Node = get_tree().current_scene.get_node("GameObjects/Props")
		var result: Array[PropInstance] = []
		for child in props.get_children():
				if child is PropInstance:
						result.append(child)
		return result
