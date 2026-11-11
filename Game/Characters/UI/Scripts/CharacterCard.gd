extends Card
class_name CharacterCard

@onready var _card_info := info as CharacterCardInfo

func die() -> void:
	texture.texture = _card_info.texture_dead
