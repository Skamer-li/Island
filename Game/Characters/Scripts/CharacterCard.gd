extends Card
class_name CharacterCard

@onready var _card_info := info as CharacterInfo



func die() -> void:
	texture.texture = _card_info.texture_dead
	_card_info.is_alive = false
	
func is_character_alive() -> bool:
	return _card_info.is_alive
