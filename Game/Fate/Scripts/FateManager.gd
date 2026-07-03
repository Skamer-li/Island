extends CardManager

const FATE_ATTRIBUTES_AMOUNT := 4

@onready var _fate_card_scene : PackedScene = load("res://Game/Fate/Scenes/FateCard.tscn")

var _gambler : Gambler = null
var _fate_deck : Array[String] = []
var _current_fate_cards : Array[FateCard]

func set_gambler(gambler : Gambler) -> void:
	_gambler = gambler

func spawn_fate_card() -> FateCard:
	assert(_gambler != null, "set gambler first")
	
	if _fate_deck.is_empty():
		_generate_fate_deck()
		
	var fate_card_string : String = _fate_deck.pop_front()
	
	var parsed_fate = _parse_fate_card_info(fate_card_string)
	if parsed_fate == {}:
		assert(false, "parsing fail")
		return 
	
	var card : FateCard = spawn_card(parsed_fate.fate, _fate_card_scene)
	card.setup(int(parsed_fate.value), parsed_fate.character, parsed_fate.symbol)
	_current_fate_cards.append(card)
	return card

func _generate_fate_deck() -> void:
	_fate_deck = _gambler.create_fate_deck(Globals.FATE_TYPES, Globals.CHARACTERS)	
	_fate_deck.assign(_gambler.shuffle(_fate_deck)) 

func _parse_fate_card_info(info : String) -> Dictionary:
	var string_parts = info.split("_")
	if len(string_parts) != FATE_ATTRIBUTES_AMOUNT:
		return {}
	return { fate = string_parts[0],
		character = string_parts[1],
		symbol = string_parts[2],
		value = string_parts[3] }

func clear_fate_cards() -> void:
	for fate_card in _current_fate_cards:
		fate_card.queue_free()
	_current_fate_cards.clear()
	
