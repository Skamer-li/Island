extends Node2D

var _gambler : Gambler = Gambler.new(228)

func _ready() -> void:
	if multiplayer.is_server():
		MultiplayerManager.all_players_loaded.connect(_initialize_game)
	MultiplayerManager.player_loaded.rpc()
	
func _initialize_game() -> void:
	var players_amount = MultiplayerManager.players.size()
	var characters = Globals.CHARACTERS.duplicate(true)
	characters.resize(players_amount)
	var chars_to_loc_dict := _gambler.create_chars_to_locs(characters)
	%CharactersManager.spawn_characters(chars_to_loc_dict)
	%LocationsManager.spawn_locations(players_amount)
	%FateManager.set_gambler(_gambler)
	

func _test() -> void:
	%LocationsManager.spawn_locations(4)
	%LocationsManager.close_location("Beach")
	var arr :Array[String]= ["Cherpack" , "First Mate", "Milady", "The Kid"]
	# OI oI OIiii oi
	
	%CharactersManager.kill_character("Cherpack")
	

func _on_button_pressed() -> void:
	%FateManager.spawn_fate_card()
