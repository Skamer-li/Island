extends Control

var _client_node = preload("res://Scenes/MainMenu/WaitingRoomClient.tscn")

func _ready() -> void:
	%StartGame.visible = false
	if multiplayer.is_server():
		MultiplayerManager.player_connected.connect(_add_client)
		MultiplayerManager.player_connected.connect(_show_start_button)
		_add_client(MultiplayerManager.player_info) # Add host

func _add_client(client_info: PlayerInfo) -> void:
	if multiplayer.is_server():
		var client_to_add = _client_node.instantiate()
		client_to_add.set_client_name(client_info.get_player_name())
		%PlayerContainer.add_child(client_to_add, true)
	
func _show_start_button(_client_info: PlayerInfo) -> void:
	if multiplayer.is_server():
		%StartGame.visible = MultiplayerManager.is_sufficient_player_amount()
