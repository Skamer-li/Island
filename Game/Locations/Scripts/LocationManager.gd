extends Spawner 
class_name LocationManager

var _locations : Dictionary[String, Location]

func get_all_locations() -> Array[Location]:
	return _locations.values()

func get_open_locations() -> Array[Location]:
	return get_all_locations().filter(func(l : Location) -> bool: return l.is_open)

func spawn_locations(locations : Array[String]) -> void:
	if not multiplayer.is_server():
		return 
	for location_name in locations:
		_spawner.spawn(location_name)

func close_location(location_name : String) -> void:
	if not multiplayer.is_server() or not _locations.has(location_name):
		return
	_locations[location_name].close()

func _spawn(data : Variant) -> Node:
	var location_name : String = data
	var location = Location.new(location_name)
	
	location.name = location_name.remove_chars(" ")
	_locations[location_name] = location
	
	node_spawned.emit(location)
	return location
