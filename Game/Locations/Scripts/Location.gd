extends Node
class_name Location

var location_name : String
var is_open : bool 

signal location_closed

func _ready() -> void:
	add_to_group("Locations")

func _init(location_name : String, is_open : bool = true) -> void:
	self.location_name = location_name
	self.is_open = is_open

func close() -> void:
	if not multiplayer.is_server():
		return
	_close.rpc()

@rpc ("authority", "call_local", "reliable")
func _close() -> void:
	is_open = false
	location_closed.emit()
