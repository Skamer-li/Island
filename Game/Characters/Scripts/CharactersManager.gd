extends CardManager
class_name CharacterManager

var _characters : Dictionary[String, CharacterCard]

@rpc ("call_local", "reliable")
func spawn_characters(chars_to_locs : Dictionary[String, String], chars_to_players : Dictionary[String, int]) -> void:
	# we assume here that given loactions are in the right order
	for character_name in chars_to_locs.keys():
		_characters[character_name] = spawn_card(character_name.remove_chars(" "))
		assert(chars_to_players.has(character_name), "Characters must be the same")
		_characters[character_name].init_attributes(chars_to_players[character_name], chars_to_locs[character_name])

func kill_character(character_name : String) -> void:
	if _characters.has(character_name):
		_characters[character_name].die()
