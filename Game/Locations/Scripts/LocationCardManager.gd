extends CardManager
class_name LocationCardManager

@export var location_manager : LocationManager

var _current_location_cards : Dictionary[String, LocationCard]

func _ready() -> void:
	super()
	location_manager.location_spawned.connect(_spawn_location_card)
	
func _spawn_location_card(location : Location) -> void:
	var location_name := location.location_name
	var location_card : LocationCard = spawn_card(location_name)
	_current_location_cards[location_name] = location_card
	
	# connection of location signals that change UI
	location.location_closed.connect(location_card.close)
