extends Phase

func enter() -> void:
	if not multiplayer.is_server():
		return
		
	print("SCAVENGE PHASE START")
	print("SCAVENGE PHASE FINISH\n")
	
	finished.emit(next_phase)
