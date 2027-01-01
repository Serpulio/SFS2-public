extends CanvasLayer
@onready var interface: Control = $Interface
@onready var pouse: Control = $Pouse
@onready var console: Control = $Console
@onready var spawn: Control = $Spawn
func _input(event: InputEvent) -> void:
	# debug
	if OS.is_debug_build():
		if event.is_action_pressed("ui_debug_quit"):
			get_tree().quit()
		if event.is_action_pressed("ui_debug_spawn") or event.is_action_released("ui_debug_spawn"):
			spawn.visible = !spawn.visible
			get_tree().paused = spawn.visible
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if spawn.visible else Input.MOUSE_MODE_CAPTURED
		if event.is_action_pressed("ui_debug_to_level_menu"):
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			var scene := load("res://Game/Scenes/Menus/Choice_test_map/Choice_test_map.tscn")
			get_tree().change_scene_to_packed(scene)
	# Game
	if event.is_action_pressed("ui_get_mouse"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if event.is_action_pressed("ui_pouse"):
		interface.visible = !interface.visible
		pouse.visible = !pouse.visible
		get_tree().paused = pouse.visible
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if pouse.visible else Input.MOUSE_MODE_CAPTURED
func _ready() -> void:
	interface.visible = true
	pouse.visible = false
