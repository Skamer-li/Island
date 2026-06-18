extends Card
class_name LocationCard

func close():
	var location_info := info as LocationInfo
	texture.texture = location_info.texture_closed
	location_info.status = location_info.Status.OPEN
