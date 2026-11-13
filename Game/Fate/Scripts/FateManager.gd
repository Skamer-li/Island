extends Spawner
class_name FateManager

const FATE_ATTRIBUTES_AMOUNT := 4

var _gambler := FateGambler.new(Globals.SEED)
var _fate_deck : Array[String] = []
var _fate : Array[Fate]

func get_all_fate() -> Array[Fate]:
	return _fate

func spawn_fate_card() -> void:
	if not multiplayer.is_server():
		return
	if _fate_deck.is_empty():
		_generate_fate_deck()
	var fate_card_string : String = _fate_deck.pop_front()
	
	var fate_info := _parse_fate_card_info(fate_card_string)
	if fate_info == {}:
		assert(false, "parsing fail")
		return 
		
	_spawner.spawn(fate_info)

func remove_all_fate() -> void:
	if not multiplayer.is_server():
		return 
	for fate in _fate:
		_despawn(fate)
	_clear_fate.rpc()

func _generate_fate_deck() -> void:
	_fate_deck = _gambler.create_fate_deck(Globals.FATE_TYPES, Globals.CHARACTERS)
	_fate_deck.assign(_gambler.shuffle(_fate_deck)) 

func _parse_fate_card_info(info : String) -> Dictionary:
	var string_parts := info.split("_")
	
	assert(len(string_parts) == FATE_ATTRIBUTES_AMOUNT)
	if len(string_parts) != FATE_ATTRIBUTES_AMOUNT:
		return {}
		
	var fate_name = string_parts[0]
	var target_character = string_parts[1]
	var escape_symbol = string_parts[2]
	var value = string_parts[3]
	
	assert(
		Globals.FATE_TYPES.has(fate_name) and
		Globals.CHARACTERS.has(target_character) and 
		Globals.FATE_CARD_SYMBOLS.has(escape_symbol) and 
		value.is_valid_int(), 
		"Invalid info."
	)
	
	if not (Globals.FATE_TYPES.has(fate_name) and
			Globals.CHARACTERS.has(target_character) and 
			Globals.FATE_CARD_SYMBOLS.has(escape_symbol) and 
			value.is_valid_int()):
		return {}
	
	return {
		"fate_name" : fate_name,
		"target_character" : target_character, 
		"escape_symbol" : escape_symbol, 
		"value" : int(value)
	}

func _spawn(data : Variant) -> Node:
	var fate = Fate.new(
		data.fate_name, 
		data.target_character,
		data.escape_symbol,
		data.value
	)
	fate.name = "%s_%s_%s_%s" % [data.fate_name, data.target_character, data.escape_symbol, str(data.value)]
	_fate.append(fate)
	node_spawned.emit(fate)
	return fate

@rpc ("authority", "call_local", "reliable")
func _clear_fate() -> void:
	_fate.clear()
