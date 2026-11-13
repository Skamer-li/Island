extends Phase
class_name LookoutPhase

var signal_fire_amount = 0 # will be replaced by a proper signal fire logic aka %SignalFire.amount

func enter() -> void:
	if not multiplayer.is_server():
		return
		
	print("LOOKOUT PHASE START")
	
	_execute(signal_fire_amount)
	
	print("LOOKOUT PHASE FINISH\n")
	
	finished.emit(next_phase)

func _execute(signal_fire_amount : int):
	print("Resolving signal fire")
