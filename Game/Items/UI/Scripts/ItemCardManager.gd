extends CardManager
class_name ItemCardManager

signal item_applied_to_character(item_name : String, character_name : String)

func _spawn_card(card_logic : Node) -> void:
	assert(card_logic is Item, "The reference object must be an Item")
	var item : Item = card_logic as Item
	
	if multiplayer.get_unique_id() == item.owner_id:
		var card : ItemCard = spawn_card(item.item_name, card_logic)
		card.applied_to_character.connect(item_applied_to_character.emit)
		_cards[str(item.get_instance_id())] = card
		card_spawned.emit(card)
	
func _despawn_card(card_logic : Node) -> void:
	assert(card_logic is Item, "The reference object must be an Item")
	var item : Item = card_logic as Item
	
	if multiplayer.get_unique_id() == item.owner_id: 
		var card_key := str(item.get_instance_id())
		if _cards.has(card_key):
			_cards[card_key].discard()
			_cards.erase(card_key)
