extends CardManager
class_name CharacterManager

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
				var character = spawn_card(character_name.remove_chars(" ")) as CharacterCard
				character.init_attributes()
				break

func kill_character(character_name : String) -> void:
	for character_card in get_children():
		if character_card is CharacterCard:
			if character_card.info.name == character_name:
				character_card.die()
