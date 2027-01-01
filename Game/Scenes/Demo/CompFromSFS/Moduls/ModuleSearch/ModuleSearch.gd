#This is from SIgnal From Space 1
#All rights reserved Serpulio
extends Node3D
@export var signal_data_base: SignalItemData
@export var show_comp: Node3D
var current_signal: GameSignal
var isload: bool
@onready var search_process_out: RichTextLabel = $Gui/SubViewport/Control/HBoxContainer/MarginContainer/Panel/VBoxLeft/MarginContainer/Panel/RichTextLabel
@onready var search_from_signal: Label = $Gui/SubViewport/Control/HBoxContainer/MarginContainer2/Panel/VBoxRight/MarginContainer/Panel/VBoxRight/MarginContainer/Panel/CompFrom
@onready var search_progress_bar: ProgressBar = $Gui/SubViewport/Control/HBoxContainer/MarginContainer2/Panel/VBoxRight/MarginContainer/Panel/VBoxRight/MarginContainer2/Panel/MarginContainer/ProgressBar
@onready var search_console_output: RichTextLabel = $Gui/SubViewport/Control/HBoxContainer/MarginContainer2/Panel/VBoxRight/MarginContainer2/Panel/MarginContainer/RichTextLabel
@onready var audio_player: AudioStreamPlayer3D = $Audio/AudioStreamPlayer3D
const audio_process: AudioStreamWAV = preload("uid://bglr03dbwlrmq")
const audio_process_finishd = preload("uid://c62uxwyc4m2tv")
func console_out(text: String) -> void:
	search_console_output.text += "\n" + text
func update_ui() -> void:
	if !current_signal:
		search_progress_bar.value = 0
		search_from_signal.text = "not found"
		console_out("signal not found")
		return
	search_from_signal.text = current_signal.from
func search_process() -> void:
	var tween := create_tween()
	tween.tween_property(search_progress_bar, "value", 100, randf_range(10, 20))
	audio_player.stream = audio_process
	audio_player.play()
	await tween.finished
	audio_player.stop()
	audio_player.stream = audio_process_finishd
	audio_player.play()
	update_ui()
func get_signal() -> void:
	console_out("search signl")
	current_signal = signal_data_base.get_random_item()
	isload = false
	search_process()
func delete_signal() -> void:
	console_out("delete signal")
	current_signal = null
	update_ui()
func signal_load() -> void:
	console_out("load signal")
	show_comp.current_signal = current_signal
	delete_signal()
func active(action: String, value: float) -> void:
	match action:
		"get_signal": 
			get_signal()
		"delete_signal":
			delete_signal()
		"load_signal":
			signal_load()
		_:
			print("Unknown Action: ", action)
