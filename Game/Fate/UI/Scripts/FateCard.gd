extends Card
class_name FateCard

@export var path_to_resources: String
@onready var _card_info := info as FateCardInfo
@onready var _fate := reference_node as Fate 

func _ready() -> void:
	super()
	%FateName.text = _fate.fate_name
	%FateTexture.texture = ResourceLoader.load(path_to_resources + _fate.fate_name + ".png")
	%FateValue.text = str(_fate.value)
	%CharacterName.text = _fate.target_character
	%SymbolTexture.texture = ResourceLoader.load(path_to_resources + _fate.escape_symbol + ".png")
