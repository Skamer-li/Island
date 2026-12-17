extends CardManager
class_name ItemCardManager

signal item_applied_to_character(item_key : int, item_name : String, character_name : String)

func _spawn_card(card_logic : Node, key : int) -> void:
	assert(card_logic is Item, "The reference object must be an Item")
	var item : Item = card_logic as Item
	
	if multiplayer.get_unique_id() == item.owner_id:
		var card : ItemCard = spawn_card(item.item_name, card_logic)
		card.applied_to_character.connect(_on_item_applied_to_character)
		card.name = item.item_name
		_cards[key] = card
		card_spawned.emit(card)
	
func _despawn_card(card_logic : Node) -> void:
	if not multiplayer.get_unique_id() == (card_logic as Item).owner_id:
		return
	for key in _cards.keys():
		if _cards[key].reference_node == card_logic:
			_cards[key].discard()
			_cards.erase(key)
			return

func _on_item_applied_to_character(item_card : ItemCard, character_card : CharacterCard) -> void:
	var key = _cards.find_key(item_card)
	var item_name := item_card.item.item_name
	var character_name := character_card.character.character_name
	item_applied_to_character.emit(key, item_name, character_name)
