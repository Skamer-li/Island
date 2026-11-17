extends Spawner
class_name ItemManager

var _items : Array[Item] = []

func _spawn(data : Variant) -> Node:
	var info : ItemInfo = _resources[data.item_id.remove_chars(" ")]
	var item := Item.new(
		data.owner_id, 
		info
	)
	item.name = item.info.item_id
	_items.append(item)
	node_spawned.emit(item)
	return item
