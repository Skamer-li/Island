extends Node2D
class_name Game

var _gambler : = GameGambler.new(Globals.SEED)
var _chars_to_players : Dictionary[String, int] = {}
var _locations : Array[String]

signal game_ready

func _ready() -> void:
	if multiplayer.is_server():
		MultiplayerManager.all_players_loaded.connect(_initialize_game)
	MultiplayerManager.player_loaded.rpc()

func _initialize_game() -> void:
	var players_amount = MultiplayerManager.players.size()
	var characters = Globals.CHARACTERS.duplicate(true)
	characters.resize(players_amount)
	_locations = Globals.LOCATIONS.duplicate(true)
	_locations.resize(players_amount)
	
	_chars_to_players = _gambler.create_chars_to_players(characters, MultiplayerManager.players.keys())
	var chars_to_locs := _gambler.create_chars_to_locs(characters, _locations)
	var chars_to_friends_and_enemies := _gambler.create_chars_to_friends_and_enemies(characters)

	%LocationManager.spawn_locations(_locations)
	%CharacterManager.spawn_characters(_chars_to_players, chars_to_locs, chars_to_friends_and_enemies)
	
	game_ready.emit()


func _spawn_fate_card() -> void:
	if not multiplayer.is_server():
		return
	%FateManager.spawn_fate_card()


func _add_item_to_character(item_name : String, character_name : String) -> void:
	if not multiplayer.is_server():
		return
	%ItemManager.add_item_to_character(item_name, character_name)


func _on_button_pressed() -> void:
	#%LocationManager.close_location("Beach")
	#%CharacterManager.kill_character("Cherpack")
	#%CharacterManager.kill_character("Snob")
	_spawn_fate_card()
	%ItemManager.add_item_to_character("Bananas", "Snob")
	if %FateManager.get_all_fate().size() > 4:
		%FateManager.remove_all_fate()
		
