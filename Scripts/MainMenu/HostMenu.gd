extends Control

var waiting_room_scene_path := "res://Scenes/MainMenu/WaitingRoom.tscn"

func _ready() -> void:
	%PortTextEdit.placeholder_text = "default: " + str(MultiplayerManager.DEFAULT_PORT)

func _on_confirm_pressed() -> void:
	var port_text : String = %PortTextEdit.text
	var port_to_send: int = port_text.to_int() if port_text.is_valid_int() else MultiplayerManager.DEFAULT_PORT
	
	MultiplayerManager.create_game(port_to_send)
	get_tree().change_scene_to_file(waiting_room_scene_path)

func _on_cancel_pressed() -> void:
	queue_free()
