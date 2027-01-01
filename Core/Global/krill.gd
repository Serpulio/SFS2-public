extends Node
signal create_krill(some_text: String, prown: Prown, delay: float)
func come(some_text: String, prown: Prown = Prown.DEFAULT, delay: float = 2) -> void:
	if !some_text:return
	create_krill.emit(some_text, prown, delay)
enum Prown {DEFAULT, BLUE, DEVELOPER, ERROR, SUCCESS, WARNING, INFO}
