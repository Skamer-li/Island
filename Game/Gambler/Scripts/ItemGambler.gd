extends Gambler
class_name ItemGambler

const ITEM_DECK_SIZE: int = 30

func _item_deck_check(deck: Array[String]) -> bool:
	return !deck.is_empty()
	
func test_create_item_deck() -> Array[String]:
	return Globals.ITEMS.duplicate()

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
