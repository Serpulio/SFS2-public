extends Node3D
const MARSIANIN = preload("uid://nitb035mbnq8")
@onready var node_3d: Node3D = $Node3D
@onready var node_3d_2: Node3D = $Node3D2
@onready var node_3d_3: Node3D = $Node3D3
var Ufos_to_spawn: Array[Node3D]
func end() -> void:
	if OS.is_debug_build():
		Krill.come("Ufo Event Ended!", Krill.Prown.DEVELOPER)
	queue_free()
func start_doing() -> void:
	if OS.is_debug_build():
		Krill.come("Ufo Event Started!", Krill.Prown.DEVELOPER)
	for node in Ufos_to_spawn:
		PropService.spawn_item_at_position.emit(MARSIANIN, node.position)
func _ready() -> void:
	Ufos_to_spawn = [node_3d, node_3d_2, node_3d_3]
	start_doing()
	$Timer.timeout.connect(end)
