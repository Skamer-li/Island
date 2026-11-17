extends Control
class_name Scavange

var _items := ["Coconut", "Blunderbuss", "Crabs", "Roasted Iguanna", "Shovel", "Medicine"]

func execute(character : Character):
	var player_id := character.owner_id
	
@rpc ("authority", "call_local", "reliable")
func _spawn_items():
	pass
