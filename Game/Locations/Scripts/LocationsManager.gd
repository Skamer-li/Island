extends CardManager
class_name LocationManager

var _locations : Dictionary[String, LocationCard]

@rpc ("call_local", "reliable")
func spawn_locations(amount : int):
	assert(amount >= 1 and amount <= 6, "Invalid locations amount")
	for i in range(amount):
		var location_index = i + 1 # location idx starts from 1
		for location_info : LocationInfo in _card_types.values():
			if location_info.index == location_index:
				_locations[location_info.name] = spawn_card(location_info.name)
				break

func close_location(location_name : String):
	assert(_locations.has(location_name), "Invalid location")
	_locations[location_name].close()
