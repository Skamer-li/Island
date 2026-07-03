class_name Gambler

var _rand = RandomNumberGenerator.new()

const ITEM_DECK_SIZE: int = 30
const MAX_CHAR_AMOUNT: int = 6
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
	
func create_players_to_chars(player_ids: Array[int], characters: Array[String]) -> Dictionary[int,String]:
	var player_to_char: Dictionary[int,String]
	for id in player_ids: 
		var character = pick_random(characters)
		characters.erase(character)
		
		player_to_char[id] = character
	
	return player_to_char

func create_chars_to_locs(characters: Array[String]) -> Dictionary[String,int]:
	var chars_to_locs : Dictionary[String, int]
	
	for i in characters.size():
		var character = pick_random(characters)
		characters.erase(character)
		
		chars_to_locs[character] = i + 1
		
	return chars_to_locs
	
