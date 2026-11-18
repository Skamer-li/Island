extends Control
class_name Scavange

func execute(character : Character):
	var player_id := character.owner_id
	
@rpc ("authority", "call_local", "reliable")
func _spawn_items():
	pass
