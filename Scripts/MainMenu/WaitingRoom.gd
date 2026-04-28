extends Control

@export var spawner : MultiplayerSpawner
@export var spawn_path : VBoxContainer

func _ready() -> void:
	spawner.spawn({
		"id": multiplayer.get_unique_id(),
		"name": MultiplayerManager.player_info["name"]
	})
	MultiplayerManager.player_connected.connect(_on_player_connected)
	MultiplayerManager.player_disconnected.connect(_on_player_disconnected)
	

func _on_player_connected(player_id: int, player_info: Dictionary) -> void:
	spawner.spawn({
		"id": player_id,
		"name": player_info["name"]
	})
	
func _on_player_disconnected(player_id: int) -> void:
	for player : WaitingRoomClient in spawn_path.get_children():
		if player.get_client_id() == player_id:
			player.queue_free()
			break

func _on_disconnect_pressed() -> void:
	multiplayer.multiplayer_peer.close()
