extends Control

const WAITING_ROOM_SCENE_PATH := "res://MainMenu/WaitingRoom/Scenes/WaitingRoom.tscn"

func _ready() -> void:
	%TextEditIP.placeholder_text = "default: " + str(MultiplayerManager.DEFAULT_SERVER_IP)
	%TextEditPort.placeholder_text = "default: " + str(MultiplayerManager.DEFAULT_PORT)

func _on_confirm_pressed() -> void:
	var name_string: String = %TextEditName.text
	var ip_string: String = %TextEditIP.text
	var port_string: String = %TextEditPort.text
	
	if !MultiplayerManager.set_player_info(name_string):
		return 
	
	var ip_to_send: String = MultiplayerManager.parse_ip(ip_string)
	var port_to_send: int = MultiplayerManager.parse_port(port_string)
		
	MultiplayerManager.join_game(ip_to_send, port_to_send)
	get_tree().change_scene_to_file(WAITING_ROOM_SCENE_PATH)

func _on_cancel_pressed() -> void:
	queue_free()
