extends Control

var waiting_room_scene_path := "res://Scenes/MainMenu/WaitingRoom.tscn"

func _ready() -> void:
	%IPTextEdit.placeholder_text = "default: " + str(MultiplayerManager.DEFAULT_SERVER_IP)
	%PortTextEdit.placeholder_text = "default: " + str(MultiplayerManager.DEFAULT_PORT)

func _on_confirm_pressed() -> void:
	var ip_text: String = %IPTextEdit.text
	var port_text: String = %PortTextEdit.text
	
	var ip_to_send: String = ip_text if ip_text.is_valid_ip_address() else MultiplayerManager.DEFAULT_SERVER_IP
	var port_to_send: int = port_text.to_int() if port_text.is_valid_int() else MultiplayerManager.DEFAULT_PORT
	
	MultiplayerManager.join_game(ip_to_send, port_to_send)
	get_tree().change_scene_to_file(waiting_room_scene_path)

func _on_cancel_pressed() -> void:
	queue_free()
