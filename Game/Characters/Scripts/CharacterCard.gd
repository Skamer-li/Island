extends Card
class_name CharacterCard

@onready var _card_info := info as CharacterInfo

var max_hp : int
var hp : int
var strength : int
var food : int = 4
var is_alive : bool = true
var location : String
var visible_items : Array[String]
var hidden_items : Array[String]

var sync_config := SceneReplicationConfig.new()

signal update_hud # for the future hud updated when character takes damage, recieves a card, etc...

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

func init_attributes(location : String) -> void:
	self.location = location
	max_hp = _card_info.strength
	hp = max_hp
	strength = _card_info.strength
	_init_sync_config()
	_create_multiplayer_synchronizer()

func die() -> void:
	texture.texture = _card_info.texture_dead
	is_alive = false
	
