extends Phase
class_name PlayerTurnPhase

@export var character_manager : CharacterManager
@export var location_manager : LocationManager

func enter() -> void:
	if not multiplayer.is_server():
		return
	print("PLAYER TURN PHASE START")
	for location in location_manager.get_open_locations():
		var location_name = location.get_location_name()
		var character : CharacterCard = character_manager.get_character_by_location(location_name)
		assert(character != null, "Character with this location wans't found")
		assert(character.is_alive, "This character is dead")
		_execute(character)
	print("PLAYER TURN PHASE FINISH\n")
	finished.emit(next_phase)

func _execute(character : CharacterCard):
	print("Executing " + character.get_character_name() + "'s turn")
