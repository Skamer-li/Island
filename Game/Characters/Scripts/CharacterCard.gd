extends Card
class_name CharacterCard

@onready var _card_info := info as CharacterInfo

var player_id : int
var location : String
var max_hp : int
var hp : int
var food : int = 4
var is_alive : bool = true

var sync_config := SceneReplicationConfig.new()

func _init_sync_config() -> void:	
	sync_config.add_property(".:hp")
	sync_config.add_property(".:food")
	sync_config.add_property(".:is_alive")
	sync_config.add_property(".:player_id")
	sync_config.add_property(".:location")

func _create_multiplayer_synchronizer() -> void:
	var multiplayer_sync = MultiplayerSynchronizer.new()
	multiplayer_sync.replication_config = sync_config
	add_child(multiplayer_sync)	

func init_attributes(player_id : int, location : String) -> void:
	self.player_id = player_id
	self.location = location
	max_hp = _card_info.strength
	hp = max_hp
	_init_sync_config()
	_create_multiplayer_synchronizer()

func die() -> void:
	texture.texture = _card_info.texture_dead
	is_alive = false
	
func is_character_alive() -> bool:
	return is_alive
