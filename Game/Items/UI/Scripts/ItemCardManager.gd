extends CardManager
class_name ItemCardManager

@export var item_manager : ItemManager

var _item_cards : Array[ItemCard]

func _ready() -> void:
	super()
	item_manager.attach_spawn(_spawn_item_card)
	
func _spawn_item_card(item : Item) -> void:
	if multiplayer.get_unique_id() == item.owner_id:
		var item_card : ItemCard = spawn_card(item.info.item_id.remove_chars(" "), item)
		_item_cards.append(item_card)
