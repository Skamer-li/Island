extends CardManager
class_name CharacterManager

var _characters : Dictionary[String, CharacterCard]

func spawn_characters(chars_to_players : Dictionary[String, int], chars_to_locs : Dictionary[String, String]) -> void:
	if not multiplayer.is_server():
		return
	_spawn_characters.rpc(chars_to_players, chars_to_locs)

func get_character(character_name : String) -> CharacterCard:
	assert(_characters.has(character_name), "Invalid character")
	return _characters[character_name]
	
func get_character_by_location(location_name : String) -> CharacterCard:
	assert(Globals.LOCATIONS.has(location_name), "Invalid location name")
	for character : CharacterCard in _characters.values():
		if character.location == location_name:
			return character
	return null
	
func get_alive_characters() -> Array[CharacterCard]:
	var characters : Array[CharacterCard] = []
	for character : CharacterCard in _characters.values():
		if character.is_alive:
			characters.append(character)
	return characters

func add_item_to_character(character_name : String, item_name : String):
	assert(_characters.has(character_name), "Invalid character")
	_characters[character_name].add_item(item_name)

@rpc("authority", "call_local", "reliable")
func _spawn_characters(chars_to_players : Dictionary[String, int], chars_to_locs : Dictionary[String, String]) -> void:
	# we assume here that given loactions are in the right order
	for character_name in chars_to_locs.keys():
		_characters[character_name] = spawn_card(character_name.remove_chars(" "))
		_characters[character_name].initialize(chars_to_players[character_name], chars_to_locs[character_name])
