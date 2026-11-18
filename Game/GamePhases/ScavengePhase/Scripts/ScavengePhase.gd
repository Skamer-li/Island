extends Phase

@export var location_manager : LocationManager
@export var character_manager : CharacterManager

func enter() -> void:
	if not multiplayer.is_server():
		return
		
	var character := _get_first_character()
	if character == null:
		assert(false, "There is no character on the open location.")
		return 
	if not character.is_alive():
		assert(false, "There is a dead character on the open location.")
		return
		
	await _execute(character, character_manager.get_alive_characters().size())
		
	print("SCAVENGE PHASE START")
	print("SCAVENGE PHASE FINISH\n")
	
	finished.emit(next_phase)

func _get_first_character() -> Character:
	var open_locations := location_manager.get_open_locations()
	if open_locations.is_empty():
		assert(false, "There should be at least one open location.")
		return
	var first_open_location := open_locations[0]
	return character_manager.get_character_by_location(first_open_location.location_name)

func _execute(character : Character, characters_amount : int):
	for i in range(characters_amount):
		%ItemManager.draw_item(character.owner_id)
	await  %ItemManager.all_cards_sent
