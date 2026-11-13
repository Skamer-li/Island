extends Gambler
class_name FateGambler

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
