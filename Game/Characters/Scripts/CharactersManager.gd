extends CardManager
class_name CharacterManager

var _characters : Dictionary[String, CharacterCard]

@rpc ("call_local", "reliable")
func spawn_characters(characters_locations_dict : Dictionary[String, int]) -> void:
	var characters_amount := characters_locations_dict.size()
	
	# asserting dominance
	var sorted_values = characters_locations_dict.values()
	sorted_values.sort()
	assert(sorted_values == range(1, characters_amount + 1), "Invalid locations' ids")
	
	for i in characters_amount:
		var location_index = i + 1
		for character_name in characters_locations_dict.keys():
			if characters_locations_dict[character_name] == location_index:
				_characters[character_name] = spawn_card(character_name.remove_chars(" "))
				_characters[character_name].init_attributes()
				break
				
func set_ids_to_characters(players_to_chars : Dictionary[int, String]):
	for id in players_to_chars.keys():
		var character_name = players_to_chars[id]
		if _characters.has(character_name):
			_characters[character_name].player_id = id

func kill_character(character_name : String) -> void:
	if _characters.has(character_name):
		_characters[character_name].die()
