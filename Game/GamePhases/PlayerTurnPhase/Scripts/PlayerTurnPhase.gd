extends Phase
class_name PlayerTurnPhase

@export var location_manager : LocationManager
@export var character_manager : CharacterManager

func enter() -> void:
	if not multiplayer.is_server():
		return
		
	print("PLAYER TURN PHASE START")
	
	var is_first_turn := true
	
	var locations := location_manager.get_open_locations()
	for location : Location in locations:
		var character := character_manager.get_character_by_location(location.location_name)
		if character == null:
			assert(false, "There is no character on the open location.")
			return 
		if not character.is_alive():
			assert(false, "There is a dead character on the open location.")
			return
		_execute(character, is_first_turn)
		is_first_turn = false
	
	print("PLAYER TURN PHASE FINISH\n")
	
	finished.emit(next_phase)

func _execute(character : Character, is_first_turn : bool):
	print("Executing " + character.character_name + "'s turn")
	if is_first_turn:
		%Scavenge.execute(character)
