extends Button


func _on_pressed() -> void:
	var cards = $"../CardManager".get_children()
	cards[0].discard()
