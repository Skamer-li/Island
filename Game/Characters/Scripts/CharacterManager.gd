extends Spawner
class_name CharacterManager

func get_all_characters() -> Array[Character]:
	var characters : Array[Character] = []
	characters.assign(_objects.values())
	return characters
	
func get_character(character_name : String) -> Character:
	for character : Character in get_all_characters():
		if character.character_name == character_name:
			return character
	return null
	
func get_alive_characters() -> Array[Character]:
	return get_all_characters().filter(func(c : Character) -> bool: return c.is_alive())

func get_character_by_location(location_name : String) -> Character:
	for character : Character in get_all_characters():
		if character.location == location_name:
			return character
	return null
	
func has_character(character_name : String) -> bool:
	return get_character(character_name) != null
	
func spawn_characters(chars_to_players : Dictionary[String, int], 
	chars_to_locs : Dictionary[String, String],
	chars_to_friends_and_enemies : Dictionary [String, Array]) -> void:

	if not multiplayer.is_server():
		return
	var characters := chars_to_locs.keys() # locations must be in a right order
	for character in characters:
		var owner_id := chars_to_players[character]
		var location := chars_to_locs[character]
		var friend : String = chars_to_friends_and_enemies[character][0]
		var enemy : String = chars_to_friends_and_enemies[character][1]
		spawn_character(owner_id, character, location, friend, enemy)

func spawn_character(owner_id : int, character_name : String, location : String, friend : String, enemy : String):
	if not multiplayer.is_server():
		return
	var data := {
		"owner_id" : owner_id,
		"character_name" : character_name,
		"location" : location,
		"friend" : friend,
		"enemy" : enemy,
		"key" : _generate_key()
	}
	_spawner.spawn(data)

func kill_character(character_name : String) -> void:
	if not multiplayer.is_server() or not has_character(character_name):
		return 
	var character := get_character(character_name)
	character.take_damage(character.hp)
	
func add_item_to_character(character_name : String, item_name : String) -> void:
	if not multiplayer.is_server() or not has_character(character_name):
		return 
	get_character(character_name).add_item(item_name)

func _spawn(data : Variant) -> Node:
	var info : CharacterInfo = _resources[data.character_name.remove_chars(" ")]
	var character = Character.new(
		data.owner_id,
		info,
		data.location,
		data.friend,
		data.enemy,
	)
	character.name = data.character_name
	node_spawned.emit(character, data.key)
	return character
