extends CardManager
class_name ItemsManager

var _current_item_cards : Array[ItemCard]

@rpc ("call_local", "reliable")
func spawn_item_card(item_name : String) -> ItemCard:	
	var card : ItemCard = spawn_card(item_name)
	_current_item_cards.append(card)
	return card
