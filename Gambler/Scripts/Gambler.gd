class_name Gambler

var _rand = RandomNumberGenerator.new()

const ITEM_DECK_SIZE: int = 30

var item_deck: Array[String]
var fate_deck: Array[String]

var _decks: Decks

func _init(decks: Decks, _seed: int = 0) -> void:
	if _seed != 0:
		_rand.seed = _seed
	else:
		_rand.randomize()
	_decks = decks
	_gamble()

func _create_item_deck() -> void:
	var item_arr = _decks.items.keys()
	var item_weigths = _decks.items.values()
	
	for _i in ITEM_DECK_SIZE:
		var item = item_arr[_rand.rand_weighted(item_weigths)]
		item_deck.append(item)
		

func _create_fate_deck() -> void:
	pass
	
func _gamble():
	_create_item_deck()
	_create_fate_deck()
