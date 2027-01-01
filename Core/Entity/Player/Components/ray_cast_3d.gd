extends RayCast3D
var pull_speed: float = 4.0 
var pull_distance: float = 5
var rotation_speed: float = 0.005
var is_grab: bool = false
var target_node: RigidBody3D
@onready var target_marker: Node3D = $TargetMarker
@onready var camera_3d: Camera3D = $".."
func _input(event: InputEvent) -> void:
	if is_grab and event is InputEventMouseButton and event.is_pressed():
		if event.button_index == MOUSE_BUTTON_LEFT:
			target_node.apply_central_impulse((-global_basis.y * 10))
			raycast_check()
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			pull_distance += 0.2
			pull_distance = clamp(pull_distance, 1.0, 15.0)
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			pull_distance -= 0.25
			pull_distance = clamp(pull_distance, 1.0, 15.0)
	if is_grab and target_node and Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		if event is InputEventMouseMotion:
			camera_3d.is_camera = false	
			rotate_grabbed_object(event.relative)
	else:
		camera_3d.is_camera = true
func rotate_grabbed_object(mouse_delta: Vector2) -> void:
	var camera_right := global_basis.x
	var camera_up := global_basis.z
	target_node.global_rotate(camera_up, -mouse_delta.x * rotation_speed)
	target_node.global_rotate(camera_right, mouse_delta.y * rotation_speed)
func raycast_interact() -> void:
	#TODO maybe make this run time updates
	force_raycast_update()
	if !is_colliding():
		Krill.come("Can not interact", Krill.Prown.WARNING)
		return
	#TODO
	@warning_ignore("untyped_declaration")
	var target = get_collider()
	if target is Node3D:
		if target.has_method("active"):
			target.active()
		else:
			if OS.is_debug_build():
				Krill.come(target.name + " Object not interactble", Krill.Prown.DEVELOPER)
			else:
				Krill.come("Object not interactble", Krill.Prown.WARNING)
#TODO idfk
@warning_ignore("shadowed_variable")
func spawan_item(spawan_item: Item) -> void:
	force_raycast_update()
	var ray_pos: Vector3 = get_collision_point()
	PropService.spawn_item_at_position.emit(spawan_item, ray_pos)
func _ready() -> void:
	PS.player_raycast_spawan_item.connect(spawan_item)
func raycast_check() -> void:
	force_raycast_update()
	if is_grab:
		is_grab = false
		target_node = null
		pull_distance = 5
		return
	if !is_colliding():
		Krill.come("Not Object", Krill.Prown.WARNING)
		return
	var target := get_collider()
	if target is RigidBody3D:
		is_grab = true
		pull_distance = (target.global_position - global_position).length()
		target_node = target
	else:
		if OS.is_debug_build():
			Krill.come("Object Cannot Grab", Krill.Prown.WARNING)
		else:
			Krill.come("It doesn't move", Krill.Prown.WARNING)
#TODO this is no way to dont use the delta tf
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	if !is_grab:return
	if target_node == null:
		is_grab = false
		return
	var target_force_position := global_position + (-global_basis.y * pull_distance)
	var direction := target_force_position - target_node.global_position
	var target_velocity := direction * pull_speed
	target_node.linear_velocity = target_velocity
	target_node.angular_velocity *= 0.6
