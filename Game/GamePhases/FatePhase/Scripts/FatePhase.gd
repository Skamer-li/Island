extends Phase
class_name FatePhase

@export var location_manager : LocationManager
@export var character_manager : CharacterManager
@export var fate_manager : FateManager

func enter() -> void:
	if not multiplayer.is_server():
		return
		
	print("FATE PHASE START")
	
	var characters := character_manager.get_alive_characters()
	var locations := location_manager.get_open_locations()
	var fate := fate_manager.get_all_fate()
	assert(characters.size() == locations.size() and locations.size() == fate.size(), "amount of all attributes should be the same")

	print("FATE PHASE FINISH\n")
	
	finished.emit(next_phase)

func _execute(characters : Array[Character], locations : Array[Location], fate : Array[Fate]) -> void:
	print("Resolving fate")
