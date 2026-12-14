extends Node

var characters_resources_path := "res://Game/Characters/Resources/"
var locations_resources_path := "res://Game/Locations/UI/Resources/"
var fate_resources_path := "res://Game/Fate/UI/Resources/"
var items_resources_path := "res://Game/Items/Resources/"

const ITEMS_COLLISION_INDEX := 1
const CHARACTERS_COLLISION_INDEX := 2
const LOCATIONS_COLLISION_INDEX := 3
const FATE_COLLISION_INDEX := 4

const SEED := 228
var FATE_CARD_SYMBOLS: Array[String] = ["Torch", "Boards", "Ship"]
var CHARACTERS : Array[String] = []
var FATE_TYPES : Array[String] = []
var ITEMS : Array[String] = []
#var FATE_CARD_SYMBOLS: Array[String] = ["Torch", "Boards", "Ship"]
#var CHARACTERS : Array[String] = ["Cherpack", "Snob", "Milady", "First Mate", "The Captain", "The Kid"]
var LOCATIONS : Array[String] = ["Beach", "Jungle", "Swamp", "Spring", "Hill", "Cave"] # just for now to be in a right order
#var FATE_TYPES : Array[String]  = ["Monkeys", "Rats", "Tsunami", "Malaria", "Boar"]

func _ready() -> void:
	_set_characters()
	#_set_locations()
	_set_fate()
	_set_items()

func _set_characters() -> void:
	var char_resources := _load_resources(characters_resources_path)
	for char_res : CharacterInfo in char_resources:
		CHARACTERS.append(char_res.name)

func _set_locations() -> void:
	var loc_resources := _load_resources(locations_resources_path) # will be replaced by a logic res
	for loc_res : LocationCardInfo in loc_resources:
		LOCATIONS.append(loc_res.name)

func _set_fate() -> void:
	var fate_resources := _load_resources(fate_resources_path) # will be replaced by a logic res
	for fate_res : FateCardInfo in fate_resources:
		FATE_TYPES.append(fate_res.name)
		
func _set_items() -> void:
	var item_resources := _load_resources(items_resources_path)
	for item_res : ItemInfo in item_resources:
		ITEMS.append(item_res.item_id)
	
func _load_resources(path_to_resources : String) -> Array[Resource]:
	var resources : Array[Resource] = []
	for file_name in DirAccess.get_files_at(path_to_resources):
			resources.append(ResourceLoader.load(path_to_resources + file_name))
	return resources
