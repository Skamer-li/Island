extends Phase

@export var fate_manager : FateManager

func enter() -> void:
	if not multiplayer.is_server():
		return
	print("END PHASE START")
	_execute()
	print("END PHASE FINISH\n")
	finished.emit(next_phase)
	
func _execute() -> void:
	fate_manager.clear_fate_cards()
	print("Fate cards are cleared")
