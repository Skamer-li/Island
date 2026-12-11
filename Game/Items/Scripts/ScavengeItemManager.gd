extends ItemManager
class_name ScavengeItemManager

var _gambler := ItemGambler.new(Globals.SEED)
var _item_deck : Array[String]
var _characters_amount : int
var _items_sent := 0

signal all_cards_sent

func _ready() -> void:
	super()
	_item_deck.assign(_gambler.test_create_item_deck())
	
func draw_items(owner_id : int, characters_amount : int):
	if not multiplayer.is_server():
		return
	if _item_deck.is_empty() or _item_deck.size() < characters_amount:
		return
	_characters_amount = characters_amount
	attach_despawn(_on_item_despawned)
	
	for i in range(characters_amount):
		_add_item(owner_id, _item_deck.pop_front())

func remove_item(item_name : String):
	if not multiplayer.is_server():
		return 
	var item := get_item(item_name)
	if item != null:
		_despawn(item)

func _add_item(owner_id : int, item_id : String) -> void:
	if not multiplayer.is_server():
		return
	_spawner.spawn({
		"owner_id" : owner_id,
		"item_id" : item_id
	})
	
func _on_item_despawned(item : Item) -> void:
	if not multiplayer.is_server():
		return
	_items_sent += 1
	if _items_sent == _characters_amount:
		_items_sent = 0
		all_cards_sent.emit()
		node_despawned.disconnect(_on_item_despawned)
