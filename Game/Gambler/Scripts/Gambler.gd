class_name Gambler

var _rand = RandomNumberGenerator.new()

const ITEM_DECK_SIZE: int = 30
func _init(_seed: int = 0) -> void:
	if _seed != 0:
		_rand.seed = _seed
	else:
		_rand.randomize()
	
func pick_random(array: Array) -> Variant:
	return array[_rand.randi_range(0, len(array) - 1)]
	
func shuffle(array: Array) -> Array:
	var new_array : Array

	for _i in len(array):
		var elem = pick_random(array)
		array.erase(elem)
		new_array.append(elem)

	return new_array

func _item_deck_check(deck: Array[String]) -> bool:
	return !deck.is_empty()

func create_item_deck(item_distribution: Dictionary[String, int]) -> Array[String]:
	var item_arr = item_distribution.keys()
	var item_weigths = item_distribution.values()
	var item_deck : Array[String]
	for _i in ITEM_DECK_SIZE:
		var item = item_arr[_rand.rand_weighted(item_weigths)]
		item_deck.append(item)
	
	if _item_deck_check(item_deck):
		return item_deck
	return create_item_deck(item_distribution)	
	
func create_fate_deck(fate_types: Array[String], characters: Array[String]) -> Array[String]:
	var fate_deck: Array[String]
	for fate in fate_types:
		var characters_array = characters.duplicate(true)
		for i in len(characters):
			var character = pick_random(characters_array)
			characters_array.erase(character)
			
			var symbol = pick_random(Globals.FATE_CARD_SYMBOLS)
			
			var fate_card = fate + "_" + character + "_" + symbol + "_" + str(i + 1)
			
			fate_deck.append(fate_card)
	return fate_deck 
	
func create_chars_to_players(characters: Array[String], player_ids: Array[int]) -> Dictionary[String, int]:
	var chars_to_players : Dictionary[String, int]
	var characters_copy = characters.duplicate(true)
	
	for id in player_ids: 
		var character = pick_random(characters_copy)
		characters_copy.erase(character)
		chars_to_players[character] = id
	
	return chars_to_players

func create_chars_to_locs(characters : Array[String], locations : Array[String]) -> Dictionary[String, String]:
	var chars_to_locs : Dictionary[String, String]
	var characters_copy = characters.duplicate(true)
	
	for location in locations:
		var character = pick_random(characters_copy)
		characters_copy.erase(character)
		chars_to_locs[character] = location
	
	return chars_to_locs
