extends Spawner
class_name ItemManager

var _items : Array[Item] = []

func add_item_to_character(character_name : String, item_id : String) -> void:
	if not multiplayer.is_server():
		return
	var characters := get_tree().get_nodes_in_group("Characters")
	for character : Character in characters:
		if character.character_name == character_name:
			character.add_item(item_id)
			_spawner.spawn({
				"character_name" : character_name,
				"item_id" : item_id
			})

func _spawn(data : Variant) -> Node:
	var info : ItemInfo = _resources[data.item_id.remove_chars(" ")]
	var item := Item.new(
		data.character_name, 
		info
	)
	item.name = item.info.item_id
	_items.append(item)
	node_spawned.emit(item)
	return item
