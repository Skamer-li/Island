extends CardManager
class_name CharacterManager

var _characters : Dictionary[String, CharacterCard]

func get_character(character_name : String):
	return _characters[character_name]

@rpc ("call_local", "reliable")
func spawn_characters(chars_to_locs : Dictionary[String, String]) -> void:
	# we assume here that given loactions are in the right order
	for character_name in chars_to_locs.keys():
		_characters[character_name] = spawn_card(character_name.remove_chars(" "))
		_characters[character_name].init_attributes(chars_to_locs[character_name])

func kill_character(character_name : String) -> void:
	if _characters.has(character_name):
		_characters[character_name].die()
