extends Node3D
@export var control_target: Node3D
@export var action: String
@export var value: float
@export var action_name: String
@onready var cpu_particles_3d: CPUParticles3D = $CPUParticles3D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player_3d: AudioStreamPlayer3D = $AudioStreamPlayer3D
@onready var label_3d: Label3D = $Label3D
func interact() -> void:
	if !control_target.is_in_group("isActive"):
		return
	cpu_particles_3d.emitting = true
	audio_stream_player_3d.play()
	animation_player.play("OnClick")
	control_target.active(action, value)
func _ready() -> void:
	label_3d.text = action_name
