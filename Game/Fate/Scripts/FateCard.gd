extends Card
class_name FateCard

@export var path_to_resources: String
@onready var _card_info := info as FateInfo

func setup(value: int, character: String, symbol: String) -> void:
	%FateName.text = _card_info.name
	%FateTexture.texture = ResourceLoader.load(path_to_resources + _card_info.name + ".png")
	%FateValue.text = str(value)
	_card_info.value = value
	%CharacterName.text = character
	_card_info.character = character
	%SymbolTexture.texture = ResourceLoader.load(path_to_resources + symbol + ".png")
	_card_info.symbol = symbol
	

func get_value() -> int:
	return _card_info.value

func get_character() -> String:
	return _card_info.character
	
func get_symbol() -> String:
	return _card_info.symbol
