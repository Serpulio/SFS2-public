@tool
extends EditorScenePostImport

const VIS_END := 850.0

func _post_import(scene: Node) -> Object:
	_process_node(scene, scene)
	return scene

func _process_node(n: Node, root: Node) -> void:
	for c in n.get_children():
		if c is MeshInstance3D:
			c.create_trimesh_collision()
			for b in c.get_children():
				if b is StaticBody3D:
					b.owner = root
					for s in b.get_children():
						s.owner = root
			c.visibility_range_end = VIS_END
		_process_node(c, root)
