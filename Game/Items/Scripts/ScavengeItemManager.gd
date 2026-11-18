extends ItemManager
class_name ScavengeItemManager

var _gambler := ItemGambler.new(Globals.SEED)
var _item_deck : Array[String]

signal all_cards_sent

func _ready() -> void:
	super()
	_item_deck.assign(_gambler.test_create_item_deck())

func draw_item(owner_id : int) -> void:
	if _item_deck.is_empty():
		return
	_add_item(owner_id, _item_deck.pop_front())

func _add_item(owner_id : int, item_id : String) -> void:
	if not multiplayer.is_server():
		return
	_spawner.spawn({
		"owner_id" : owner_id,
		"item_id" : item_id
	})
