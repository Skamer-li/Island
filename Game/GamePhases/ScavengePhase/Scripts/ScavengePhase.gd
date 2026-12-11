extends Phase

@export var location_manager : LocationManager
@export var character_manager : CharacterManager

signal item_sent(item_name : String, character_name : String)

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
		
	_execute(character, character_manager.get_alive_characters().size())
		
	print("SCAVENGE PHASE START")
	print("SCAVENGE PHASE FINISH\n")


func _get_first_character() -> Character:
	var open_locations := location_manager.get_open_locations()
	if open_locations.is_empty():
		assert(false, "There should be at least one open location.")
		return
	var first_open_location := open_locations[0]
	return character_manager.get_character_by_location(first_open_location.location_name)

func _execute(character : Character, characters_amount : int):
	%ItemManager.draw_items(character.owner_id, characters_amount)

func _on_item_applied_to_character(item_name : String, character_name : String) -> void:
	send_item.rpc_id(1, item_name, character_name)

@rpc ("any_peer", "call_local", "reliable")
func send_item(item_name : String, character_name : String) -> void:
	item_sent.emit(item_name, character_name)
	%ItemManager.remove_item(item_name)

func _end_phase() -> void:
	finished.emit(next_phase)
