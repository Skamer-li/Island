extends Node
class_name Synchronizable

var _sync_config := SceneReplicationConfig.new()

func _init(props : Array[String]) -> void:
	_init_sync_config(props)
	_create_multiplayer_synchronizer()

func _init_sync_config(props : Array[String]) -> void:
	for prop in props:
		_sync_config.add_property(prop)
		_sync_config.property_set_spawn(prop, true)
		_sync_config.property_set_replication_mode(prop, SceneReplicationConfig.REPLICATION_MODE_ON_CHANGE)

func _create_multiplayer_synchronizer() -> void:
	var multiplayer_sync = MultiplayerSynchronizer.new()
	multiplayer_sync.replication_config = _sync_config
	add_child(multiplayer_sync)
