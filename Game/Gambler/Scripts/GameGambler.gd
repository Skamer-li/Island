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

# Bogoing this shit...

func generate_enemies(characters : Array[String]) -> Array[String]:
	var enemies : Array[String] = characters.duplicate(true)
	var characters_copy = characters.duplicate(true)
	enemies.assign(shuffle(characters_copy))
	for i in range(characters.size()):
		if characters[i] == enemies[i]:
			enemies = generate_enemies(characters)
	
	return enemies

# Recursion goes brrrrrrrrrrrr

func generate_friends(characters : Array[String], enemies : Array[String]) -> Array[String]:
	var frens : Array[String] = characters.duplicate(true)
	var characters_copy = characters.duplicate(true)
	
	frens.assign(shuffle(characters_copy))
	
	for i in range(characters.size()):
		if frens[i] == characters[i] or frens[i] == enemies[i]:
			frens = generate_friends(characters, enemies)
	return frens

func create_chars_to_friends_and_enemies(characters : Array[String]) -> Dictionary[String, Array]:
	var chars_to_friends_and_enemies : Dictionary[String, Array]
	var enemies = generate_enemies(characters)
	var friends = generate_friends(characters, enemies)
	print(enemies.size())
	print(friends.size())


	for i in characters.size():
		chars_to_friends_and_enemies[characters[i]] = [friends[i], enemies[i]]
		
	print(chars_to_friends_and_enemies)	
	return chars_to_friends_and_enemies
