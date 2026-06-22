extends Button

var deck_set:= load("res://Game/Gambler/Resources/TestSet.tres")

func _on_pressed() -> void:
	var chars = $"../Chars"
	var hand = $"../Hand"
	for i in 6:
	  var gambler = Gambler.new(deck_set,4,1)
	for i in 5:
		chars.spawn_card("Ahab.tres")
		hand.spawn_card("Ahab.tres")


func _on_discard_check_pressed() -> void:
	var card = $"../Chars".get_child(0) as Card
	card.discard()
