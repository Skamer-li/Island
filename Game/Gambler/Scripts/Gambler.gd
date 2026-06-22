class_name Gambler

var _rand = RandomNumberGenerator.new()

const ITEM_DECK_SIZE: int = 30
const MAX_CHAR_AMOUNT: int = 6
const FATE_CARD_SYMBOLS: Array[String] = ["Fire", "Boards", "Ship"]

var _item_deck: Array[String]
var _fate_deck: Array[String]
var _player_char: Dictionary[int, String]
var _char_loc: Dictionary[String, int]

func _init(deck_set: DeckSet, player_amount: int, _seed: int = 0) -> void:
	if _seed != 0:
		_rand.seed = _seed
	else:
		_rand.randomize()
	_gamble(deck_set, player_amount)
	
func _pick_random(array: Array) -> Variant:
	return array[_rand.randi_range(0, len(array) - 1)]
	
func _shuffle(array: Array) -> Array:
	var new_array : Array

	for _i in len(array):
		var elem = _pick_random(array)
		array.erase(elem)
		new_array.append(elem)

	return new_array

func _item_deck_check() -> bool:
	return !_item_deck.is_empty()

func _create_item_deck(deck : Deck) -> void:
	var item_arr = deck.deck.keys()
	var item_weigths = deck.deck.values()
	while (!_item_deck_check()):
		for _i in ITEM_DECK_SIZE:
			var item = item_arr[_rand.rand_weighted(item_weigths)]
			_item_deck.append(item)
		
func _create_fate_deck(deck_set : DeckSet) -> void:
	var fate_cards = deck_set.fate_deck.deck
	for fate in fate_cards:
		var character_deck = deck_set.character_deck.deck.duplicate()
		for i in MAX_CHAR_AMOUNT:
			var character = _pick_random(character_deck)
			character_deck.erase(character)
			
			var symbol = _pick_random(FATE_CARD_SYMBOLS)
			
			var fate_card = fate + "_" + character + "_" + symbol + "_" + str(i + 1)
			
			_fate_deck.append(fate_card)
		
func _create_chars_to_players(deck: Deck, player_amount: int) -> void:
	assert(!MultiplayerManager.players.is_empty(), "Multiplayer needs to exist for this to work")
	var char_deck = deck.deck.duplicate()
	var player_ids = MultiplayerManager.players.keys().duplicate() 

	for i in player_amount: 
		var id = _pick_random(player_ids)
		player_ids.erase(id)
		
		_player_char[id] = char_deck[i]
	
func _create_chars_to_loc(deck: Deck, player_amount: int) -> void:
	var char_deck = deck.deck.duplicate()
	for i in player_amount:
		var character = _pick_random(char_deck)
		char_deck.erase(character)
		_char_loc[character] = i
	
func _gamble(deck_set: DeckSet, player_amount: int) -> void:
	_create_item_deck(deck_set.item_deck)
	_create_fate_deck(deck_set)
	_create_chars_to_players(deck_set.character_deck, player_amount)
	_create_chars_to_loc(deck_set.character_deck, player_amount)

	_item_deck.assign(_shuffle(_item_deck))
	_fate_deck.assign(_shuffle(_fate_deck))

	print(_fate_deck)
	print(_item_deck)
	print(_player_char)
	print(_char_loc)

func get_characters() -> Dictionary[int, String]:
	return _player_char
	
func get_locations() -> Dictionary[String,int]:
	return _char_loc

func get_fate(amount : int = 1) -> Array[String]:
	if amount < 1:
		return []
	var fate_cards : Array[String]
	for _i in amount:
		var card = _fate_deck.pop_front()
		_fate_deck.append(card)
		fate_cards.append(card)
	
	if amount > len(_fate_deck):
		_fate_deck.assign(_shuffle(_fate_deck))
	
	return fate_cards
	
func get_items(amount : int = 1) -> Array[String]:
	if amount < 1:
		return []
	if amount >= len(_item_deck):
		return _item_deck
		
	var items: Array[String]
	for _i in amount:
		items.append(_item_deck.pop_front())
	
	return items
