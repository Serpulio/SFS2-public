extends Node3D
const POINT := preload("uid://mvqw2qomrrad")
@export var yc: float = 10
@export var xc: float = 10
@export var zc: float = 10
@export var ys: float = 10
@export var xs: float = 10
@export var zs: float = 10
func start() -> void:
	for yi in range(yc):
		for xi in range(xc):
			for zi in range(zc):
				var new_scene := POINT.instantiate()
				add_child(new_scene)
				if new_scene is Node3D:
					new_scene.global_position = global_position + Vector3(xs * xi, ys * yi, zs * zi)
