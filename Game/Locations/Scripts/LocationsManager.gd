extends CardManager
class_name LocationManager

func spawn_locations(amount : int):
	assert(amount >= 1 and amount <= 6, "Invalid locations amount")
	for i in range(amount):
		var location_index = i + 1 # location idx starts from 1
		for location_info : LocationInfo in _card_types.values():
			if location_info.index == location_index:
				spawn_card(location_info.name)
				break

func close_location(location : String):
	for location_card in get_children():
		if location_card is LocationCard:
			if location_card.info.name == location:
				location_card.close()
