extends CardManager
class_name ItemCardManager

signal item_applied_to_character(item_key : int, item_name : String, character_name : String)

func _ready() -> void:
	super()
	card_spawned.connect(_on_item_card_spawned)

func _spawn_card(card_logic : Node, key : int) -> void:
	assert(card_logic is Item, "The reference object must be an Item")
	if not multiplayer.get_unique_id() == (card_logic as Item).owner_id:
		return
	super(card_logic, key)
	
func _despawn_card(card_logic : Node) -> void:
	assert(card_logic is Item, "The reference object must be an Item")
	if not multiplayer.get_unique_id() == (card_logic as Item).owner_id:
		return
	super(card_logic)
	
func _on_item_card_spawned(card : ItemCard) -> void:
	card.applied_to_character.connect(_on_item_applied_to_character)

func _on_item_applied_to_character(item_card : ItemCard, character_card : CharacterCard) -> void:
	var key = _cards.find_key(item_card)
	var item_name := item_card.item.item_name
	var character_name := character_card.character.character_name
	item_applied_to_character.emit(key, item_name, character_name)
