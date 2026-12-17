extends CardManager
class_name ItemCardManager

signal item_applied_to_character(item_name : String, character_name : String)

func _spawn_card(card_logic : Node, key : int) -> void:
	assert(card_logic is Item, "The reference object must be an Item")
	var item : Item = card_logic as Item
	
	if multiplayer.get_unique_id() == item.owner_id:
		var card : ItemCard = spawn_card(item.item_name, card_logic)
		card.applied_to_character.connect(item_applied_to_character.emit)
		_cards[key] = card
		card_spawned.emit(card)
	
func _despawn_card(key : int) -> void:
	if not _cards.has(key):
		return
		
	var item : Item = (_cards[key] as ItemCard)._item
	if multiplayer.get_unique_id() == item.owner_id: 
		if _cards.has(key):
			_cards[key].discard()
			_cards.erase(key)
