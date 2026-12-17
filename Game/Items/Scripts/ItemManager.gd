extends Spawner
class_name ItemManager

func get_all_items() -> Array[Item]:
	var items : Array[Item] = []
	items.assign(_objects.values())
	return items

func get_item(item_name : String) -> Item:
	for item : Item in get_all_items():
		if item.item_name == item_name:
			return item
	return null

func _spawn(data : Variant) -> Node:
	var info : ItemInfo = _resources[data.item_id.remove_chars(" ")]
	var item := Item.new(
		data.owner_id, 
		info
	)
	item.name = item.item_name
	node_spawned.emit(item, data.key)
	return item
