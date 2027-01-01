extends ColorRect
var animation_time: float = 0.2
func turn_on() -> void:
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	visible = true
	offset_transform_scale = Vector2(1, 0)
	tween.tween_property(self, "offset_transform_scale", Vector2(1, 1.5), animation_time)
	tween.tween_property(self, "offset_transform_scale", Vector2(1, 1.2), animation_time/3)
	await tween.finished
func turn_off() -> void:
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "offset_transform_scale", Vector2(1, 0), animation_time)
	await tween.finished
	visible = false
func _ready() -> void:
	visible = false
	if get_parent() is Control:
		get_parent().mouse_entered.connect(turn_on)
		get_parent().mouse_exited.connect(turn_off)
