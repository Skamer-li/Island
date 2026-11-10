extends Card
class_name LocationCard

@onready var _location_info := info as LocationInfo

func close() -> void:
	texture.texture = _location_info.texture_closed
