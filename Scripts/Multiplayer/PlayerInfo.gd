class_name PlayerInfo
extends Node

var _player_name: String

func _init(player_name: String) -> void:
	self._player_name = player_name
	
func get_player_name() -> String:
	return _player_name
