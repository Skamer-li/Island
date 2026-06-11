extends Node

var _serializers: Dictionary = {}
var _deserializers: Dictionary = {}

func _ready() -> void:
	_register_class_serialization("PlayerInfo", _serialize_player_info, _deserialize_player_info)
	
func _register_class_serialization(class_type: String, serializer: Callable, deserializer: Callable) -> void:
	_serializers[class_type] = serializer
	_deserializers[class_type] = deserializer

func serialize(object: Object) -> String:
	var type = object.get_script().get_global_name()
	if _serializers.has(type):
		return _serializers[type].call(object)
	return ""
	
func deserialize(type: String, json_string: String) -> Object:
	if _serializers.has(type):
		return _deserializers[type].call(json_string)
	return null
	
func _parse_json_string(json_string: String) -> Dictionary:
	var json = JSON.new()
	json.parse(json_string)
	return json.data as Dictionary
	
func _serialize_player_info(object: PlayerInfo) -> String:
	var dict = {
		player_name = object.get_player_name(),
		player_id = object.get_player_id()
	}
	return JSON.stringify(dict)
	
func _deserialize_player_info(json_string: String) -> PlayerInfo:
	var parsed_dict = _parse_json_string(json_string)
	
	var player_name = parsed_dict.player_name
	var player_id = parsed_dict.player_id
	
	return PlayerInfo.new(player_name, player_id)
	
