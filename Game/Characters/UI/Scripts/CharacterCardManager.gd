extends CardManager
class_name CharacterCardManager

@export var character_manager : CharacterManager

var _character_card : Dictionary[String, CharacterCard]

func _ready() -> void:
	super()
	character_manager.attach(_spawn_character_card)

func _spawn_character_card(character : Character) -> void:
	var character_name = character.character_name
	_character_card[character_name] = spawn_card(character_name.remove_chars(" "))
	character.died.connect(_character_card[character_name].die)
