extends CardManager
class_name FateCardManager

func _spawn_card(card_logic : Node, key : int) -> void:
	var card := spawn_card((card_logic as Fate).fate_name, card_logic)
	card.name = card_logic.name
	_cards[key] = card
	card_spawned.emit(card)
