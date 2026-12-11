extends Spawner 
class_name LocationManager

func get_all_locations() -> Array[Location]:
	var locations : Array[Location] = []
	locations.assign(_objects.values())
	return locations
	
func get_location(location_name : String) -> Location:
	return _objects.get(location_name) as Location

func get_open_locations() -> Array[Location]:
	return get_all_locations().filter(func(l : Location) -> bool: return l.is_open)

func spawn_locations(locations : Array[String]) -> void:
	if not multiplayer.is_server():
		return 
	for location_name in locations:
		_spawner.spawn(location_name)

func close_location(location_name : String) -> void:
	if not multiplayer.is_server() or not has(location_name):
		return
	get_location(location_name).close()

func _spawn(data : Variant) -> Node:
	var location_name : String = data
	var location = Location.new(location_name)
	location.name = location_name
	node_spawned.emit(location)
	return location
