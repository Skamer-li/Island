extends Gambler
class_name GameGambler

func create_chars_to_players(characters: Array[String], player_ids: Array[int]) -> Dictionary[String, int]:
	var chars_to_players : Dictionary[String, int]
	var characters_copy = characters.duplicate(true)
	
	for id in player_ids: 
		var character = pick_random(characters_copy)
		characters_copy.erase(character)
		chars_to_players[character] = id
	
	return chars_to_players

func create_chars_to_locs(characters : Array[String], locations : Array[String]) -> Dictionary[String, String]:
	var chars_to_locs : Dictionary[String, String]
	var characters_copy = characters.duplicate(true)
	
	for location in locations:
		var character = pick_random(characters_copy)
		characters_copy.erase(character)
		chars_to_locs[character] = location
	
	return chars_to_locs
