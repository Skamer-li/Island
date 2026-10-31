extends Card
class_name CharacterCard

@onready var _card_info := info as CharacterInfo

# constant values initialized on creation
var max_hp : int
var strength : int

# other values that should be syncronized
var hp : int
var food : int = 4
var is_alive : bool = true
var location : String

var hand_items : Array[String]
var equipement : Array[String]

var sync_config := SceneReplicationConfig.new()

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

func _init_sync_config() -> void:	
	sync_config.add_property(".:hp")
	sync_config.add_property(".:food")
	sync_config.add_property(".:is_alive")
	sync_config.add_property(".:location")

func _create_multiplayer_synchronizer() -> void:
	var multiplayer_sync = MultiplayerSynchronizer.new()
	multiplayer_sync.replication_config = sync_config
	add_child(multiplayer_sync)	

func initialize(location : String) -> void:
	self.location = location
	_init_sync_config()
	_create_multiplayer_synchronizer()

@rpc ("call_local", "reliable")
func add_item(item_name : String) -> void:
	hand_items.append(item_name)
	update_hud.emit()

func die() -> void:
	texture.texture = _card_info.texture_dead
	is_alive = false
	
