extends CardManager

const FATE_ATTRIBUTES_AMOUNT := 4
@onready var _fate_card_scene : PackedScene = load("res://Game/Fate/Scenes/FateCard.tscn")
var _gambler : Gambler
var _fate_deck : Array[String] = []
var _fate_cards : Array[FateCard]

func set_gambler(gambler : Gambler) -> void:
	_gambler = gambler

func spawn_fate_card() -> void:
	if _fate_deck.is_empty():
		_update_fate_deck()
		
	var fate_card_string : String = _gambler.pick_random(_fate_deck)
	_fate_deck.erase(fate_card_string)
	
	var parsed_fate = _parse_fate_card_info(fate_card_string)
	if parsed_fate == {}:
		return 
	
	var card : FateCard = spawn_card(parsed_fate.fate, _fate_card_scene)
	card.setup(parsed_fate.value, parsed_fate.character, parsed_fate.symbol)
	_fate_cards.append(card)

func _update_fate_deck():
	_fate_deck = _gambler.create_fate_deck(["Monkeys", "Rats", "Tsunami", "Malaria", "Boar"], 
		["Cherpack", "Snob", "Milady", "First Mate", "The Captain", "The Kid"])

func _parse_fate_card_info(info : String) -> Dictionary:
	var string_parts = info.split("_")
	if len(string_parts) != FATE_ATTRIBUTES_AMOUNT:
		return {}
	return { fate = string_parts[0],
		character = string_parts[1],
		symbol = string_parts[2],
		value = string_parts[3] }

func clear_fate_cards() -> void:
	for fate_card in _fate_cards:
		fate_card.queue_free()
	_fate_cards.clear()
	
