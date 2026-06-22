extends Button

var deck_set:= load("res://Game/Gambler/Resources/TestSet.tres")

func _on_pressed() -> void:
	var chars = $"../Chars"
	var hand = $"../Hand"
	var gambler = Gambler.new(deck_set,4,1)
	for i in 5:
		chars.spawn_card("Ahab.tres")
		hand.spawn_card("Ahab.tres")
