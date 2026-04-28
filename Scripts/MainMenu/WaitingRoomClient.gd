extends Control
class_name WaitingRoomClient

var client_id : int
var client_name : String

func initialize(id, name):
	client_id = id
	client_name = name
	%Name.text = name

func get_client_id() -> int:
	return client_id
	
func get_client_name() -> String:
	return client_name
