extends CardManager
class_name  FateCardManager

const FATE_ATTRIBUTES_AMOUNT := 4

@onready var _fate_card_scene : PackedScene = load("res://Game/Fate/Scenes/FateCard.tscn")

var _fate_deck : Array[String] = []
var _current_fate_cards : Array[FateCard]

func get_current_fate_cards() -> Array[FateCard]:
	return _current_fate_cards

func spawn_fate_card(gambler : Gambler) -> void:
	if not multiplayer.is_server():
		return
	if _fate_deck.is_empty():
		_generate_fate_deck(gambler)
	var fate_card_string : String = _fate_deck.pop_front()
	_spawn_fate_card.rpc(fate_card_string)

func clear_fate_cards() -> void:
	if not multiplayer.is_server():
		return
	_clear_fate_cards.rpc()

func _generate_fate_deck(gambler : Gambler) -> void:
	_fate_deck = gambler.create_fate_deck(Globals.FATE_TYPES, Globals.CHARACTERS)
	_fate_deck.assign(gambler.shuffle(_fate_deck)) 

func _parse_fate_card_info(info : String) -> Dictionary:
	var string_parts := info.split("_")
	assert(len(string_parts) == FATE_ATTRIBUTES_AMOUNT)
	if len(string_parts) != FATE_ATTRIBUTES_AMOUNT:
		return {}
	return { fate = string_parts[0],
		character = string_parts[1],
		symbol = string_parts[2],
		value = string_parts[3] }

@rpc ("authority", "call_local", "reliable")
func _spawn_fate_card(fate_card_string : String) -> FateCard:	
	var parsed_fate = _parse_fate_card_info(fate_card_string)
	if parsed_fate == {}:
		assert(false, "parsing fail")
		return 
	
	var card : FateCard = spawn_card(parsed_fate.fate, _fate_card_scene)
	card.setup(int(parsed_fate.value), parsed_fate.character, parsed_fate.symbol)
	_current_fate_cards.append(card)
	return card

@rpc ("authority", "call_local", "reliable")
func _clear_fate_cards() -> void:
	for fate_card in _current_fate_cards:
		fate_card.queue_free()
	_current_fate_cards.clear()
