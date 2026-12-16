extends CardManager
class_name FateCardManager

func _spawn_card(card_logic : Node) -> void:
	var card := spawn_card((card_logic as Fate).fate_name, card_logic)
	_cards[card_logic.name] = card
	card_spawned.emit(card)
