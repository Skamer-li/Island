extends Phase
class_name FatePhase

@export var character_manager : CharacterManager
@export var location_manager : LocationManager
@export var fate_manager : FateManager

func enter() -> void:
	if not multiplayer.is_server():
		return
	print("FATE PHASE START")
	var characters : Array[CharacterCard] = character_manager.get_alive_characters()
	var locations : Array[LocationCard] = location_manager.get_open_locations()
	var fate : Array[FateCard] = fate_manager.get_current_fate_cards()
	assert(characters.size() == locations.size() and locations.size() == fate.size(), "amount of all attributes should be the same")
	_execute(characters, locations, fate)
	print("FATE PHASE FINISH\n")
	finished.emit(next_phase)

func _execute(characters : Array[CharacterCard], locations : Array[LocationCard], fate : Array[FateCard]) -> void:
	print("Resolving fate")
