extends CardManager
class_name  FateManager

const FATE_ATTRIBUTES_AMOUNT := 4

@onready var _fate_card_scene : PackedScene = load("res://Game/Fate/Scenes/FateCard.tscn")

var _current_fate_cards : Array[FateCard]

func get_current_fate_cards() -> Array[FateCard]:
	return _current_fate_cards

@rpc ("call_local", "reliable")
func spawn_fate_card(fate_card_string : String) -> FateCard:	
	var parsed_fate = _parse_fate_card_info(fate_card_string)
	if parsed_fate == {}:
		assert(false, "parsing fail")
		return 
	
	var card : FateCard = spawn_card(parsed_fate.fate, _fate_card_scene)
	card.setup(int(parsed_fate.value), parsed_fate.character, parsed_fate.symbol)
	_current_fate_cards.append(card)
	return card

func _parse_fate_card_info(info : String) -> Dictionary:
	var string_parts = info.split("_")
	if len(string_parts) != FATE_ATTRIBUTES_AMOUNT:
		return {}
	return { fate = string_parts[0],
		character = string_parts[1],
		symbol = string_parts[2],
		value = string_parts[3] }

@rpc ("reliable", "call_local")
func clear_fate_cards() -> void:
	for fate_card in _current_fate_cards:
		fate_card.queue_free()
	_current_fate_cards.clear()
	
