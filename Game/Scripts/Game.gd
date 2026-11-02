extends Node2D

var _gambler : Gambler = Gambler.new(228)
var _fate_deck : Array[String] = []
var _chars_to_players : Dictionary[String, int] = {}
var _locations : Array[String]

# GAME INITIALIZATION

func _ready() -> void:
	if multiplayer.is_server():
		MultiplayerManager.all_players_loaded.connect(_initialize_game)
	MultiplayerManager.player_loaded.rpc()

@rpc ("call_local", "reliable")
func _initialize_hud(character_name : String, player_name : String):
	%CharacterHUD.initialize(%CharactersManager.get_character(character_name), player_name)

func _initialize_game() -> void:
	var players_amount = MultiplayerManager.players.size()
	var characters = Globals.CHARACTERS.duplicate(true)
	characters.resize(players_amount)
	_locations = Globals.LOCATIONS.duplicate(true)
	_locations.resize(players_amount)
	
	_chars_to_players = _gambler.create_chars_to_players(characters, MultiplayerManager.players.keys())
	var chars_to_locs := _gambler.create_chars_to_locs(characters, _locations)
	
	# spawn characters and locations
	%CharactersManager.spawn_characters.rpc(chars_to_locs)
	%LocationsManager.spawn_locations.rpc(players_amount)
	
	# hud initialization for each player
	for character in _chars_to_players:
		var player_id = _chars_to_players[character]
		_initialize_hud.rpc_id(player_id, character, MultiplayerManager.players[player_id].player_name)
		

# MAIN LOOP

func _loop():
	while true:
		# player turns
		for location_name in _locations:
			if %LocationsManager.is_location_open(location_name):
				var character : CharacterCard = %CharactersManager.get_character_by_location(location_name)
				assert(character != null, "Character with this location wans't found")
				assert(character.is_alive, "This character is dead")
				%PlayerTurnPhase.execute(character)
				
		# lookout
		var signal_fire_amount = 0 # will be replaced by a proper signal fire logic aka %SignalFire.amount
		%LookoutPhase.execute(signal_fire_amount)
		
		# fate resolving
		var characters : Array[CharacterCard] = %CharactersManager.get_alive_characters()
		var locations : Array[LocationCard] = %LocationsManager.get_open_locations()
		var fate : Array[FateCard] = %FateManager.get_current_fate_cards()
		assert(characters.size() == locations.size() and locations.size() == fate.size(), "amount of all attributes should be the same")
		
		%FatePhase.execute(characters, locations, fate)
		
		# hunger 
		characters = %CharactersManager.get_alive_characters()
		%HungerPhase.execute(characters)
		
		# end turn 
		%FateManager.clear_fate_cards.rpc()
		

# FATE MANAGEMENT

func _generate_fate_deck() -> void:
	_fate_deck = _gambler.create_fate_deck(Globals.FATE_TYPES, Globals.CHARACTERS)	
	_fate_deck.assign(_gambler.shuffle(_fate_deck)) 

func _spawn_fate_card():
	if multiplayer.is_server():
		if _fate_deck.is_empty():
			_generate_fate_deck()
		var fate_card_string : String = _fate_deck.pop_front()
		%FateManager.spawn_fate_card.rpc(fate_card_string)


# ITEM MANAGEMENT

func _add_item_to_character(character_name : String, item_name : String) -> void:
	if multiplayer.is_server():
		var player_id := _chars_to_players[character_name]
		%ItemsManager.spawn_item_card.rpc_id(player_id, item_name)
		%CharactersManager.add_item_to_character(character_name, item_name)


# TESTS

func _on_button_pressed() -> void:
	_spawn_fate_card()
	_add_item_to_character("First Mate", "Coconut")
	#%LocationsManager.close_location("Beach")

func _test() -> void:
	%LocationsManager.spawn_locations(4)
	%LocationsManager.close_location("Beach")
	var arr :Array[String]= ["Cherpack" , "First Mate", "Milady", "The Kid"]
