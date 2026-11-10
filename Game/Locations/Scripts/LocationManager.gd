extends Node
class_name LocationManager

var _current_locations : Dictionary[String, Location]

signal location_spawned(location : Location)

func spawn_locations(locations : Array[String]) -> void:
	if !multiplayer.is_server():
		return
	_spawn_locations.rpc(locations)
	
func get_location(location_name : String) -> Location:
	assert(_current_locations.has(location_name), "This location does not exist.")
	if !_current_locations.has(location_name):
		return null
	return _current_locations[location_name]
	
func close_location(location_name : String) -> void:
	if !multiplayer.is_server() or !_current_locations.has(location_name):
		return
	_current_locations[location_name].close()
	
@rpc("authority", "call_local", "reliable")
func _spawn_locations(locations : Array[String]) -> void:
	for location_name in locations:
		var new_location = Location.new(location_name)
		_current_locations[location_name] = new_location
		add_child(new_location)
		location_spawned.emit(new_location)
