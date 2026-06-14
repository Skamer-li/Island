extends Button


func _on_pressed() -> void:
	var chars = $"../Chars"
	var hand = $"../Hand"
	for i in 5:
		chars.spawn_card("Ahab.tres")
		hand.spawn_card("Ahab.tres")
