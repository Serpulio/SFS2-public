extends Node
func _ready() -> void:
	$FastTick.timeout.connect(GTS.fast_tick.emit)
	$MediumTick.timeout.connect(GTS.medium_tick.emit)
	$LongTick.timeout.connect(GTS.long_tick.emit)
