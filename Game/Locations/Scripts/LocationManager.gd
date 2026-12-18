extends Spawner 
class_name LocationManager

func get_all_locations() -> Array[Location]:
	var locations : Array[Location] = []
	locations.assign(_objects.values())
	return locations
	
func get_location(location_name : String) -> Location:
	for location : Location in get_all_locations():
		if location.location_name == location_name:
			return location
	return null

func get_open_locations() -> Array[Location]:
	return get_all_locations().filter(func(l : Location) -> bool: return l.is_open)
	
func has_location(location_name : String) -> bool:
	return get_location(location_name) != null

func spawn_locations(locations : Array[String]) -> void:
	if not multiplayer.is_server():
		return 
	for location_name in locations:
		var data = {
			"location_name" : location_name,
			"key" : _generate_key()
		}
		_spawner.spawn(data)

func close_location(location_name : String) -> void:
	if not multiplayer.is_server() or not has_location(location_name):
		return
	get_location(location_name).close()

func _spawn(data : Variant) -> Node:
	var location_name : String = data.location_name
	var location = Location.new(location_name)
	location.name = location_name
	node_spawned.emit(location, data.key)
	return location
