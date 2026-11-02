extends CardManager
class_name ItemsManager

var _current_item_cards : Array[ItemCard]

# player id here will be replaced by an attribute owner_id in character card that will be passed
# also should add a check if the item name is valid
func spawn_item_card(player_id : int, item_name : String) -> void:
	if not multiplayer.is_server():
		return
	_spawn_item_card.rpc_id(player_id, item_name)

@rpc("authority", "call_local", "reliable")
func _spawn_item_card(item_name : String) -> void:	
	var card : ItemCard = spawn_card(item_name)
	_current_item_cards.append(card)
