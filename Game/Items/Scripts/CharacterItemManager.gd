extends ItemManager
class_name CharacterItemManager

func add_item_to_character(character_name : String, item_id : String) -> void:
	if not multiplayer.is_server():
		return
	var characters := get_tree().get_nodes_in_group("Characters")
	for character : Character in characters:
		if character.character_name == character_name:
			character.add_item(item_id)
			_spawner.spawn({
				"owner_id" : character.owner_id,
				"item_id" : item_id
			})
