extends Button


func _on_pressed() -> void:
	var chars = $"../Chars"
	var hand = $"../Hand"
	for i in 5:
		chars.spawn_card(chars.get_card_type("Ahab"))
		hand.spawn_card(hand.get_card_type("0"))
