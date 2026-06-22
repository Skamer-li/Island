extends Card
class_name LocationCard

@onready var _location_info := info as LocationInfo

func close() -> void:
	texture.texture = _location_info.texture_closed
	_location_info.is_open = false
	
func is_location_open() -> bool:
	return _location_info.is_open
