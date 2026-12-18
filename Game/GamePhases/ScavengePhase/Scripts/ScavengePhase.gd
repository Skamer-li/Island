extends Phase

@export var location_manager : LocationManager
@export var character_manager : CharacterManager
@onready var scavange_item_manager := %ItemManager

signal item_sent(item_name : String, character_name : String)

var _receivers : Array[String]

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
		
	print("SCAVENGE PHASE START")
	
	if scavange_item_manager.cards_left_in_deck() == 0:
		print("No more items left")
		_finish()
	
	var characters_alive := character_manager.get_alive_characters()
	
	# setting characters to receive a card
	_receivers.clear()
	for c in characters_alive:
		_receivers.append(c.character_name)
	
	_execute(character, characters_alive.size())

func _get_first_character() -> Character:
	var open_locations := location_manager.get_open_locations()
	if open_locations.is_empty():
		assert(false, "There should be at least one open location.")
		return null
	var first_open_location := open_locations[0]
	return character_manager.get_character_by_location(first_open_location.location_name)

func _execute(character : Character, characters_amount : int):
	scavange_item_manager.draw_items(character.owner_id, characters_amount)

# letting the host manage the sending logic 
func _on_item_applied_to_character(item_key : int, item_name : String, character_name : String) -> void:
	_send_item.rpc_id(1, item_key, item_name, character_name)

@rpc ("any_peer", "call_local", "reliable")
func _send_item(item_key : int, item_name : String, character_name : String) -> void:
	if not multiplayer.is_server():
		return 
	if not _receivers.has(character_name):
		printerr("You can't send two cards to the same character")
		return 
	
	item_sent.emit(item_name, character_name)
	scavange_item_manager.remove_item(item_key)
	
	print("sigma")
	
	_receivers.erase(character_name)
	if _receivers.is_empty() or scavange_item_manager.current_cards_amount() == 0:
		_finish()

func _finish() -> void:
	if not multiplayer.is_server():
		return 
	finished.emit(next_phase)
	print("SCAVENGE PHASE FINISH\n")
