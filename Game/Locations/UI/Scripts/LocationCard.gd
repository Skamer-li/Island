extends Card
class_name LocationCard

@onready var _location_info := info as LocationCardInfo
@onready var _location := reference_node as Location

func _ready() -> void:
	super()
	hitbox.set_collision_layer_value(Globals.LOCATIONS_COLLISION_INDEX, true)
	_location.closed.connect(_close)

func _close() -> void:
	texture.texture = _location_info.texture_closed
