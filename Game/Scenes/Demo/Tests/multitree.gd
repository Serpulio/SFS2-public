extends MultiMeshInstance3D
const TREE := preload("uid://csywr1e1rxoha")
@export var is_enabeled := true
func _find_first_mesh(node: Node) -> Mesh:
	if node is MeshInstance3D and node.mesh != null:
		return node.mesh
	for child in node.get_children():
		var found := _find_first_mesh(child)
		if found != null:
			return found
	return null
func setup_multi_tree() -> void:
	var markers: Array[Marker3D] = []
	for child in get_children():
		if child is Marker3D:
			markers.append(child)
	var tree_instance := TREE.instantiate()
	var tree_mesh := _find_first_mesh(tree_instance)
	tree_instance.free()
	if tree_mesh == null:
		push_warning("Could not find a Mesh inside TREE scene.")
		return
	var multi_mesh_tree := MultiMesh.new()
	multi_mesh_tree.transform_format = MultiMesh.TRANSFORM_3D
	multi_mesh_tree.mesh = tree_mesh
	multi_mesh_tree.instance_count = markers.size()
	for idx in range(markers.size()):
		multi_mesh_tree.set_instance_transform(idx, markers[idx].transform)
	multimesh = multi_mesh_tree
func _ready() -> void:
	if !is_enabeled:
		return
	setup_multi_tree()
