extends Phase
class_name PlayerTurnPhase

@export var location_manager : LocationManager
@export var character_manager : CharacterManager

func enter() -> void:
	if not multiplayer.is_server():
		return
		
	print("PLAYER TURN PHASE START")
	
	var locations := location_manager.get_open_locations()
	for location : Location in locations:
		var character := character_manager.get_character_by_location(location.location_name)
		if character == null:
			assert(false, "There is no character on the open location.")
			return 
		if not character.is_alive():
			assert(false, "There is a dead character on the open location.")
			return
		_execute(character)
	
		await get_tree().create_timer(2).timeout

	print("PLAYER TURN PHASE FINISH\n")
	
	finished.emit(next_phase)

func _execute(character : Character):
	print("Executing " + character.character_name + "'s turn")
