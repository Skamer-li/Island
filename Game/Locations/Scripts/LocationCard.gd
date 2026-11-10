extends Card
class_name LocationCard

@onready var _location_info := info as LocationInfo

var is_open := true

func get_location_name() -> String:
	return _location_info.name

func _refresh_visuals() -> void:
	if not is_open:
		texture.texture = _location_info.texture_closed

@rpc ("authority", "call_remote", "reliable")
func sync_info(new_is_open : bool) -> void:
	is_open = new_is_open
	_refresh_visuals()

func sync_and_update():
	if not multiplayer.is_server():
		return
	sync_info.rpc(is_open)
	_refresh_visuals()

func close() -> void:
	is_open = false
	sync_and_update()
