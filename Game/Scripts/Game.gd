extends Node2D


func _ready() -> void:
	%LocationsManager.spawn_locations(4)
	%LocationsManager.close_location("Beach")
	var arr :Array[String]= ["Cherpack" , "First Mate", "Milady", "The Kid"]
	# OI oI OIiii oi
	var gambler = Gambler.new(228)
	%CharactersManager.spawn_characters(gambler.create_chars_to_locs(arr))
	%CharactersManager.kill_character("Cherpack")
	%FateManager.set_gambler(gambler)
	


func _on_button_pressed() -> void:
	%CharactersManager.test()
	%FateManager.spawn_fate_card()
