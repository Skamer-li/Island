extends ItemManager
class_name ScavengeItemManager

var _items_list := Globals.ITEMS.duplicate()

func add_item(owner_id : int):
	if not multiplayer.is_server():
		return
	if _items_list.is_empty():
		return
	_add_item(owner_id, _items_list.pop_front())

func _add_item(owner_id : int, item_id : String) -> void:
	if not multiplayer.is_server():
		return
	_spawner.spawn({
		"owner_id" : owner_id,
		"item_id" : item_id
	})
