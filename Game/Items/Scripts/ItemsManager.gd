extends CardManager
class_name ItemManager

var _current_item_cards : Array[ItemCard]

# also should add a check if the item name is valid
func spawn_item_card(character : CharacterCard, item_name : String) -> void:
	if not multiplayer.is_server():
		return
	_spawn_item_card.rpc_id(character.owner_id, item_name)
	character.add_item(item_name)

@rpc("authority", "call_local", "reliable")
func _spawn_item_card(item_name : String) -> void:	
	var card : ItemCard = spawn_card(item_name)
	_current_item_cards.append(card)
