extends ItemManager
class_name ScavengeItemManager

var _gambler := ItemGambler.new(Globals.SEED)
var _item_deck : Array[String]

func _ready() -> void:
	super()
	#_item_deck.assign(_gambler.test_create_item_deck())
	_item_deck.assign(["Bananas", "Coconut", "Blunderbuss", "Bananas", "Crabs", "Medicine"])
	
func cards_left_in_deck() -> int:
	return _item_deck.size()
	
func current_cards_amount() -> int:
	return _objects.size()
	
func draw_items(owner_id : int, characters_amount : int) -> void:
	if not multiplayer.is_server():
		return
	
	# characters amount when there are enough cards and what's left otherwise
	for i in range(min(characters_amount, cards_left_in_deck())):
		_add_item(owner_id, _item_deck.pop_front())

func remove_item(item_name : String):
	if not multiplayer.is_server():
		return 
	var item := get_item(item_name)
	if item != null:
		despawn(item)

func _add_item(owner_id : int, item_id : String) -> void:
	if not multiplayer.is_server():
		return
	_spawner.spawn({
		"owner_id" : owner_id,
		"item_id" : item_id,
		"key" : _generate_key()
	})
