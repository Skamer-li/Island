extends Phase

@export var character_manager : CharacterManager

func enter() -> void:
	if not multiplayer.is_server():
		return
		
	print("HUNGER PHASE START")
	
	var characters := character_manager.get_alive_characters()
	_execute(characters)
	
	print("HUNGER PHASE FINISH\n")
	
	finished.emit(next_phase)

func _execute(characters : Array[Character]) -> void:
	print("Hunger for everyone!")
