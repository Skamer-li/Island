extends Node2D

var _gambler : Gambler = Gambler.new(228)
var _fate_deck : Array[String] = []

func _ready() -> void:
	if multiplayer.is_server():
		MultiplayerManager.all_players_loaded.connect(_initialize_game)
	MultiplayerManager.player_loaded.rpc()
	
func _initialize_game() -> void:
	var players_amount = MultiplayerManager.players.size()
	var characters = Globals.CHARACTERS.duplicate(true)
	characters.resize(players_amount)
	
	var chars_to_loc_dict := _gambler.create_chars_to_locs(characters.duplicate(true))
	%CharactersManager.spawn_characters.rpc(chars_to_loc_dict)
	
	var players_to_chars = _gambler.create_players_to_chars(MultiplayerManager.players.keys(), characters)
	%CharactersManager.set_ids_to_characters(players_to_chars)
	
	%LocationsManager.spawn_locations.rpc(players_amount)

func _spawn_fate_card():
	if multiplayer.is_server():
		if _fate_deck.is_empty():
			_generate_fate_deck()
		var fate_card_string : String = _fate_deck.pop_front()
		%FateManager.spawn_fate_card.rpc(fate_card_string)

func _generate_fate_deck() -> void:
	_fate_deck = _gambler.create_fate_deck(Globals.FATE_TYPES, Globals.CHARACTERS)	
	_fate_deck.assign(_gambler.shuffle(_fate_deck)) 

func _on_button_pressed() -> void:
	_spawn_fate_card()

func _test() -> void:
	%LocationsManager.spawn_locations(4)
	%LocationsManager.close_location("Beach")
	var arr :Array[String]= ["Cherpack" , "First Mate", "Milady", "The Kid"]
	# OI oI OIiii oi
	
	%CharactersManager.kill_character("Cherpack")
