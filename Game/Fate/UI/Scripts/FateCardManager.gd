extends CardManager
class_name FateCardManager

func _ready() -> void:
	max_objects = MultiplayerManager.players.size()
	super()
