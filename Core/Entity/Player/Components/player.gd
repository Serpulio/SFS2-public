extends CharacterBody3D
#vars
const max_walking_speed: float = 4.0
const max_sprint_speed: float = 10.0
const base_fov: float = 81.0
const JUMP_VELOCITY = 4.5
var walking_speed: float = 5.0
var noclip: bool = false
#Signals
signal change_flashlight
signal interact_node
signal grab_node
#onready
@onready var ray_cast: RayCast3D = %RayCast3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
#func
func return_transform() -> void:
	PS.player_transform = transform
func set_transftorm(new: Transform3D) -> void:
	transform = new
func _ready() -> void:
	PS.update_player_transform.connect(return_transform)
	PS.set_player_transform.connect(set_transftorm)
	walking_speed = max_walking_speed
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_flashlight"):
		change_flashlight.emit()
	if event.is_action_pressed("ui_sprint"):
		if PS.food < 30:
			Krill.come("I am hungry", Krill.Prown.WARNING)
			return
		if PS.energy < 30:
			Krill.come("I tired", Krill.Prown.WARNING)
			return
		walking_speed = max_sprint_speed
	if event.is_action_released("ui_sprint"):
		walking_speed = max_walking_speed 
	if event.is_action_pressed("ui_interact"):
		interact_node.emit()
	if event.is_action_pressed("ui_grub"):
		grab_node.emit()
	if !OS.is_debug_build():
		return
	if event.is_action_pressed("ui_debug_noclip"):
		noclip = !noclip
		$CollisionShape3D.disabled = noclip

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	#TODO dumb way to do jump fr
	if Input.is_action_just_pressed("ui_accept"):
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if noclip:
		var velociti_db: float = (abs(velocity.x) + abs(velocity.z) + abs(velocity.y))*0.3
		var cam_basis: Basis = $Camera3D.global_transform.basis
		var cdirection: Vector3 = (cam_basis.z * input_dir.y + cam_basis.x * input_dir.x).normalized()
		#This is the ddogsshit
		if !$NoclipWind.playing:
			$NoclipWind.play()
		$NoclipWind.volume_db = lerp($NoclipWind.volume_db, velociti_db * 0.3, 10 * delta)
		if cdirection.length() > 0:
			velocity = cdirection * (walking_speed ** 2)
			$Camera3D.fov = lerp($Camera3D.fov, base_fov+(velociti_db/4) , 10 * delta)
		else:
			velocity = velocity.move_toward(Vector3.ZERO, walking_speed)
			$Camera3D.fov = lerp($Camera3D.fov, base_fov+(velociti_db/10) , 10 * delta)
	else:
		if $NoclipWind.playing:
			if $NoclipWind.volume_db > 0:
				$NoclipWind.volume_db = lerp($NoclipWind.volume_db, -5.0, 1 * delta)
			else:
				$NoclipWind.stop()
		if direction:
			if is_on_floor():
				animation_player.play("walk", -1, walking_speed / max_walking_speed)
			velocity.x = direction.x * walking_speed
			velocity.z = direction.z * walking_speed
			$Camera3D.fov = lerp($Camera3D.fov, base_fov+(walking_speed*6)/max_walking_speed , 10 * delta)
		else:
			animation_player.play("idle")
			velocity.x = move_toward(velocity.x, 0, walking_speed)
			velocity.z = move_toward(velocity.z, 0, walking_speed)
			$Camera3D.fov = lerp($Camera3D.fov, base_fov, 10 * delta)
	move_and_slide()
