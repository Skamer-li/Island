extends CardManager
class_name ItemCardManager

@export var item_manager : ItemManager

var _item_cards : Dictionary[String, ItemCard]

signal item_applied_to_character(item_name : String, character_name : String)

func _ready() -> void:
	super()
	item_manager.attach_spawn(_spawn_item_card)
	item_manager.attach_despawn(_despawn_item_card)
	
func _spawn_item_card(item : Item) -> void:
	if multiplayer.get_unique_id() == item.owner_id:
		var item_card : ItemCard = spawn_card(item.info.item_id.remove_chars(" "), item)
		_item_cards[item.name] = item_card
		item_card.applied_to_character.connect(item_applied_to_character.emit)
		
func _despawn_item_card(item : Item) -> void:
	if multiplayer.get_unique_id() == item.owner_id:
		_item_cards[item.name].queue_free()
		_item_cards.erase(item.name)
