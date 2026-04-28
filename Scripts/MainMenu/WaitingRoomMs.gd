extends MultiplayerSpawner

var player_scene = preload("res://Scenes/MainMenu/WaitingRoomClient.tscn")

func _ready() -> void:
	spawn_function = _spawn_player

func _spawn_player(player_info: Dictionary) -> WaitingRoomClient:
	var player : WaitingRoomClient = player_scene.instantiate()
	var id = player_info["id"]
	var name = player_info["name"]
	player.initialize(id, name)
	return player
