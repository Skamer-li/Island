extends Card
class_name CharacterCard

@onready var _card_info := info as CharacterInfo

# constant values initialized on creation
var owner_id : int
var max_hp : int
var strength : int

# other values that should be syncronized
var hp : int
var food : int = 4
var is_alive : bool = true
var location : String

var hand_items : Array[String]
var equipment : Array[String]

signal update_hud # for the future hud updated when character takes damage, recieves a card, etc...

func _ready() -> void:
	super()
	max_hp = _card_info.strength
	hp = max_hp
	strength = _card_info.strength
	
func get_character_name() -> String:
	return _card_info.name

func get_power() -> int:
	return strength # termorary, will be replaced by strength + item bonuses

func _refresh_visuals() -> void:
	if not is_alive:
		texture.texture = _card_info.texture_dead

@rpc ("authority", "call_remote", "reliable")
func sync_info(new_hp : int, 
			new_food : int, 
			new_is_alive : bool, 
			new_location : String, 
			new_hand_items : Array[String],
			new_equipment : Array[String]) -> void:
	hp = new_hp
	food = new_food
	is_alive = new_is_alive
	location = new_location
	hand_items.assign(new_hand_items)
	equipment.assign(new_equipment)
	_refresh_visuals()
	update_hud.emit()

func sync_and_update():
	if not multiplayer.is_server():
		return
	sync_info.rpc(hp, food, is_alive, location, hand_items, equipment)
	_refresh_visuals()
	update_hud.emit()

func initialize(owner_id : int, location : String) -> void:
	self.owner_id = owner_id
	self.location = location
	sync_and_update()

func add_item(item_name : String) -> void:
	hand_items.append(item_name)
	sync_and_update()

func die() -> void:
	is_alive = false
	sync_and_update()
	
