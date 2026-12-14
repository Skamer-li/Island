extends Card
class_name CharacterCard

@onready var _card_info := info as CharacterCardInfo
@onready var _character := reference_node as Character

func _ready() -> void:
	super()
	hitbox.set_collision_layer_value(Globals.CHARACTERS_COLLISION_INDEX, true) 
	_character.died.connect(_die)

func _die() -> void:
	texture.texture = _card_info.texture_dead
