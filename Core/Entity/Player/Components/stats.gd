extends HBoxContainer
@onready var food_value: Label = $Margin/Stats/Stats/Stats/Food/Value
@onready var energy_value: Label = $Margin/Stats/Stats/Stats/Energy/Value
@onready var money: Label = $Margin/Stats/Stats/Stats/Money/Value
func update_stats() -> void:
	food_value.text = str(PS.food)
	energy_value.text = str(PS.energy)
	money.text = str(PS.money)
func _ready() -> void:
	PS.update_player_stats.connect(update_stats)
