extends ItemManager
class_name ScavengeItemManager

var _items_list := ["Coconut", "Blunderbuss", "Crabs", "Roasted Iguanna", "Shovel", "Medicine"] # will be replaced with gambler
# ahhh i dont know, they should probably use the same gambler as the main one.......


func _add_item(owner_id : int, item_id : String) -> void:
	if not multiplayer.is_server():
		return
	_spawner.spawn({
		"owner_id" : owner_id,
		"item_id" : item_id
	})
