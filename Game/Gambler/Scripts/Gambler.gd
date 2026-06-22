class_name Gambler

var _rand = RandomNumberGenerator.new()

const ITEM_DECK_SIZE: int = 30
const MAX_CHAR_AMOUNT: int = 6
const FATE_CARD_SYMBOLS: Array[String] = ["Fire", "Boards", "Ship"]

var item_deck: Array[String]
var fate_deck: Array[String]

var player_amount: int

enum DECKS{
	ITEMS,
	FATE,
}

func _init(deck_set: DeckSet, player_amount_new, _seed: int = 0) -> void:
	if _seed != 0:
		_rand.seed = _seed
	else:
		_rand.randomize()
	player_amount = player_amount_new
	_gamble(deck_set)
	

func _item_deck_check() -> bool:
	return true

func _create_item_deck(deck : Deck) -> void:
	var item_arr = deck.deck.keys()
	var item_weigths = deck.deck.values()
	
	while (!_item_deck_check()):
		for _i in ITEM_DECK_SIZE:
			var item = item_arr[_rand.rand_weighted(item_weigths)]
			item_deck.append(item)
		
func _create_fate_deck(deck_set : DeckSet) -> void:
	var fate_cards = deck_set.fate_deck.deck
	for fate in fate_cards:
		var character_deck = deck_set.character_deck.deck.duplicate()
		for i in MAX_CHAR_AMOUNT:
			var character = character_deck.pick_random()
			character_deck.erase(character)
			
			var symbol = FATE_CARD_SYMBOLS.pick_random()
			
			var fate_card = fate + "_" + character + "_" + symbol + "_" + str(i + 1)
			
			fate_deck.append(fate_card)
			
	
	
func _gamble(deck_set: DeckSet):
	_create_item_deck(deck_set.item_deck)
	_create_fate_deck(deck_set)


	print(fate_deck)
	print(item_deck)
