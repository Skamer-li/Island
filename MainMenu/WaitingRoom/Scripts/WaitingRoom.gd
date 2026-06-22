extends Control

const MAIN_MENU_SCENE_PATH := "res://MainMenu/Scenes/MainMenu.tscn"
var _player_node = preload("res://MainMenu/WaitingRoom/Scenes/WaitingRoomPlayer.tscn")

var _player_nodes: Dictionary[int, Node] = {}

func _ready() -> void:
	%StartGame.visible = false
	if multiplayer.is_server():
		MultiplayerManager.player_connected.connect(_add_player)
		MultiplayerManager.player_connected.connect(_show_start_button)
		MultiplayerManager.player_disconnected.connect(_remove_player)
		_add_player(1, MultiplayerManager.player_info) # Add host
		%RoomName.text = MultiplayerManager.player_info.get_player_name() + "'s room"
	else:
		MultiplayerManager.server_disconnected.connect(_on_disconnect_pressed)

func _add_player(player_id: int, player_info: PlayerInfo) -> void:
	if multiplayer.is_server():
		var player_to_add = _player_node.instantiate()
		player_to_add.set_player_name(player_info.get_player_name())
		player_to_add.res.name = "Aoboaoao"
		%PlayerContainer.add_child(player_to_add, true)
		_player_nodes[player_id] = player_to_add
		
func _remove_player(player_id: int) -> void:
	if multiplayer.is_server():
		%PlayerContainer.remove_child(_player_nodes[player_id])
		_show_start_button(player_id, null)
	
func _show_start_button(_player_id: int, _player_info: PlayerInfo) -> void:
	if multiplayer.is_server():
		%StartGame.visible = MultiplayerManager.is_sufficient_player_amount()

func _on_disconnect_pressed() -> void:
	MultiplayerManager.remove_multiplayer_peer()
	get_tree().change_scene_to_file(MAIN_MENU_SCENE_PATH)


func _on_start_game_pressed() -> void:
	if multiplayer.is_server():
		MultiplayerManager.load_game.rpc("res://Game/Scenes/Game.tscn")
