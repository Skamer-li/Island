extends Node2D
class_name Game

var _gambler : Gambler = Gambler.new(228)
var _chars_to_players : Dictionary[String, int] = {}
var _locations : Array[String]

signal game_ready

# GAME INITIALIZATION

func _ready() -> void:
	if multiplayer.is_server():
		MultiplayerManager.all_players_loaded.connect(_initialize_game)
	MultiplayerManager.player_loaded.rpc()

@rpc("authority", "call_local", "reliable")
func _initialize_hud(character_name : String, player_name : String):
	%CharacterHUD.initialize(%CharacterManager.get_character(character_name), player_name)

func _initialize_game() -> void:
	var players_amount = MultiplayerManager.players.size()
	var characters = Globals.CHARACTERS.duplicate(true)
	characters.resize(players_amount)
	_locations = Globals.LOCATIONS.duplicate(true)
	_locations.resize(players_amount)
	
	_chars_to_players = _gambler.create_chars_to_players(characters, MultiplayerManager.players.keys())
	var chars_to_locs := _gambler.create_chars_to_locs(characters, _locations)
	
	# spawn characters and locations
	%CharacterManager.spawn_characters(chars_to_locs)
	%LocationManager.spawn_locations(players_amount)
	
	# hud initialization for each player
	for character in _chars_to_players:
		var player_id = _chars_to_players[character]
		_initialize_hud.rpc_id(player_id, character, MultiplayerManager.players[player_id].player_name)
	
	game_ready.emit()
	
# FATE MANAGEMENT

func _spawn_fate_card() -> void:
	if not multiplayer.is_server():
		return
	%FateManager.spawn_fate_card(_gambler)


# ITEM MANAGEMENT

func _add_item_to_character(character_name : String, item_name : String) -> void:
	if multiplayer.is_server():
		var player_id := _chars_to_players[character_name]
		%ItemManager.spawn_item_card(player_id, item_name)
		%CharacterManager.add_item_to_character(character_name, item_name)


# TESTS

func _on_button_pressed() -> void:
	_spawn_fate_card()
	_add_item_to_character("First Mate", "Coconut")
	#%LocationsManager.close_location("Beach")

func _test() -> void:
	%LocationManager.spawn_locations(4)
	%LocationManager.close_location("Beach")
	var arr :Array[String]= ["Cherpack" , "First Mate", "Milady", "The Kid"]
