extends Control

const WAITING_ROOM_SCENE_PATH := "res://MainMenu/WaitingRoom/Scenes/WaitingRoom.tscn"

func _ready() -> void:
	%PortTextEdit.placeholder_text = "default: " + str(MultiplayerManager.DEFAULT_PORT)

func _on_confirm_pressed() -> void:
	var name_string: String = %TextEditName.text
	var port_string : String = %PortTextEdit.text
	
	if !MultiplayerManager.set_player_info(name_string):
		return 
		
	var port_to_send: int = MultiplayerManager.parse_port(port_string)
	
	MultiplayerManager.create_game(port_to_send)
	get_tree().change_scene_to_file(WAITING_ROOM_SCENE_PATH)

func _on_cancel_pressed() -> void:
	queue_free()
