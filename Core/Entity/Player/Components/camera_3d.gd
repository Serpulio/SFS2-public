extends Camera3D

@export var sensitivity: float = 0.005
@export var is_camera: bool = true
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
@warning_ignore("untyped_declaration")
# TODO shit
func _input(event) -> void:
	if !is_camera:return
	if event is InputEventMouseMotion:
		get_parent().rotate_y(-event.relative.x * sensitivity)
		rotation.x -= event.relative.y * sensitivity
		rotation.x = clamp(rotation.x, deg_to_rad(-100), deg_to_rad(100))
func _physics_process(delta: float) -> void:
	var t := 1.0 - exp(-20.0 * delta)
	$FlashLight.global_rotation.y = lerp_angle($FlashLight.global_rotation.y, global_rotation.y, t)
	$FlashLight.global_rotation.x = lerp_angle($FlashLight.global_rotation.x, global_rotation.x, t)
	$FlashLight.global_position = global_position
