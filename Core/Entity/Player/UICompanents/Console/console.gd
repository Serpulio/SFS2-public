extends Control
const PRINT_TEXT_PANEL: PackedScene = preload("uid://ev6k3sbgy3nw")
func create_print_panel(text: String, prown: Krill.Prown, delay: float = 2) -> void:
	var cansole_panel: Control = PRINT_TEXT_PANEL.instantiate()
	add_child(cansole_panel)
	if cansole_panel.has_method("set_print_text"):
		cansole_panel.set_print_text(text)
	if cansole_panel.has_method("set_print_prown"):
		cansole_panel.set_print_prown(prown)
	cansole_panel.delay = delay
func _ready() -> void:
	Krill.create_krill.connect(create_print_panel)
