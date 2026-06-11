extends Control

var _waiting_room_scene_path := "res://Scenes/MainMenu/WaitingRoom/WaitingRoom.tscn"

func _ready() -> void:
	%PortTextEdit.placeholder_text = "default: " + str(MultiplayerManager.DEFAULT_PORT)

func _on_confirm_pressed() -> void:
	var name_string: String = %TextEditName.text
	var port_string : String = %PortTextEdit.text
	
	if !MultiplayerManager.set_player_info(name_string):
		return 
		
	var port_to_send: int = MultiplayerManager.parse_port(port_string)
	
	MultiplayerManager.create_game(port_to_send)
	get_tree().change_scene_to_file(_waiting_room_scene_path)

func _on_cancel_pressed() -> void:
	queue_free()
