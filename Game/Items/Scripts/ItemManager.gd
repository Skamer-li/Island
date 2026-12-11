extends Spawner
class_name ItemManager

func get_item(item_name : String) -> Item:
	return _objects.get(item_name) as Item

func _spawn(data : Variant) -> Node:
	var info : ItemInfo = _resources[data.item_id.remove_chars(" ")]
	var item := Item.new(
		data.owner_id, 
		info
	)
	item.name = item.item_name
	node_spawned.emit(item)
	return item
