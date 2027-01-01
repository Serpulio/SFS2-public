extends Control
@export var delay: float = 0
func set_print_text(text: String) -> void:
	%ConsoleShit.text = text
func set_print_prown(prown: Krill.Prown) -> void:
	if !%Krillion.has_method("set_krill_prown"):
		return
	%Krillion.set_krill_prown(prown)
func _ready() -> void:
	%ConsoleShit.visible_ratio = 0
	offset_transform_position = offset_transform_position + Vector2(500, 0)
	var tween1: Tween = create_tween()
	tween1.tween_property(self, "offset_transform_position:x", offset_transform_position.x - 600.0, 0.4).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	tween1.chain().tween_property(self, "offset_transform_position:x", offset_transform_position.x - 500.0, 0.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	$AudioStreamPlayer.play()
	var text_tween: Tween = create_tween()
	text_tween.tween_property(%ConsoleShit, "visible_ratio", 1, 2)
	await tween1.finished
	await get_tree().create_timer(delay).timeout
	var tween: Tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 1.0)
	tween.parallel().tween_property(self, "offset_transform_position:x", offset_transform_position.x + 350.0, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	await tween.finished
	queue_free()
