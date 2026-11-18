extends Control
class_name Scavange

signal finished

func execute(character : Character, characters_amount : int):
	var player_id := character.owner_id
	for i in range(characters_amount):
		%ItemManager.add_item(player_id)
