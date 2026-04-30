extends Control

@export var spawner : MultiplayerSpawner
@export var spawn_path : VBoxContainer

const MIN_PLAYER_AMOUNT = 4

var main_menu_scene_path := "res://Scenes/MainMenu/MainMenu.tscn" 
var game_scene_path := "res://Scenes/Game/Game.tscn"

func _ready() -> void:
	%StartGame.visible = false
	MultiplayerManager.player_connected.connect(_on_player_connected)
	MultiplayerManager.player_disconnected.connect(_on_player_disconnected)
	
	if multiplayer.is_server():
		#set room name and spawn host
		%RoomName.text = MultiplayerManager.player_info["name"] + "'s Room"
		spawner.spawn({
			"id": multiplayer.get_unique_id(),
			"name": MultiplayerManager.player_info["name"]
		})
	
func _set_start_game_button_visibility():
	if MultiplayerManager.players.size() >= MIN_PLAYER_AMOUNT:
		%StartGame.visible = true
	else:
		%StartGame.visible = false

func _on_player_connected(player_id: int, player_info: Dictionary) -> void:
	if multiplayer.is_server():
		_set_start_game_button_visibility()
		#spawn new client
		spawner.spawn({
			"id": player_id,
			"name": player_info["name"]
		})
	
func _on_player_disconnected(player_id: int) -> void:
	#if host disconnects, every client goes back in main menu
	if player_id == 1:
		get_tree().change_scene_to_file(main_menu_scene_path)
		return
	
	
	if multiplayer.is_server():
		#delete client from the list of players
		for player : WaitingRoomClient in spawn_path.get_children():
			if player.get_client_id() == player_id:
				player.queue_free()
				break
		_set_start_game_button_visibility()

func _on_disconnect_pressed() -> void:
	if multiplayer.multiplayer_peer != null:
		multiplayer.multiplayer_peer.close()
	get_tree().change_scene_to_file(main_menu_scene_path)

func _on_start_game_pressed() -> void:
	MultiplayerManager.load_game.rpc(game_scene_path)
