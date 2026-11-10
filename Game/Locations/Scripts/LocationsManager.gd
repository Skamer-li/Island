extends CardManager
class_name LocationManager

var _locations : Dictionary[String, LocationCard]

func spawn_locations(amount : int) -> void:
	if not multiplayer.is_server():
		return
	_spawn_locations.rpc(amount)

func get_open_locations() -> Array[LocationCard]:
	var locations : Array[LocationCard] = []
	for location : LocationCard in _locations.values():
		if location.is_open:
			locations.append(location)
	return locations

func close_location(location_name : String) -> void:
	assert(_locations.has(location_name), "Invalid location")
	_locations[location_name].close()
	
func is_location_open(location_name : String) -> bool:
	assert(_locations.has(location_name), "Invalid location")
	return _locations[location_name].is_open

@rpc("authority", "call_local", "reliable")
func _spawn_locations(amount : int) -> void:
	assert(amount >= 1 and amount <= 6, "Invalid locations amount")
	for i in range(amount):
		var location_index = i + 1 # location idx starts from 1
		for location_info : LocationInfo in _card_types.values():
			if location_info.index == location_index:
				_locations[location_info.name] = spawn_card(location_info.name)
				break
