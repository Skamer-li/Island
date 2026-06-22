extends Node2D


func _ready() -> void:
	%LocationsManager.spawn_locations(4)
	%LocationsManager.close_location("Beach")
	var dict : Dictionary[String, int]
	dict = {"Cherpack" : 2, "First Mate" : 1, "Milady" : 3, "The Kid" : 4}
	%CharactersManager.spawn_characters(dict)
	%CharactersManager.kill_character("Cherpack")
	# OI oI OIiii oi
