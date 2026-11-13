extends Synchronizable
class_name Location

var location_name : String
var is_open : bool:
	set(value):
		is_open = value
		if not is_open:
			closed.emit()

signal closed

func _ready() -> void:
	add_to_group("Locations")

func _init(location_name : String, is_open : bool = true) -> void:
	self.location_name = location_name
	self.is_open = is_open
	
	super([".:is_open"])

func close() -> void:
	if not multiplayer.is_server():
		return
	is_open = false
