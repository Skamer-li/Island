class_name PlayerInfo
extends Node

var _player_name: String
var _player_id: int

func _init(player_name: String, player_id: int) -> void:
	self._player_name = player_name
	self._player_id = player_id
	
func get_player_name() -> String:
	return _player_name
	
func get_player_id() -> int:
	return _player_id
