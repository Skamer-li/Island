extends Control

var host_menu_scene = preload("res://MainMenu/Scenes/HostMenu.tscn")
var join_menu_scene = preload("res://MainMenu/Scenes/JoinMenu.tscn")

func _on_host_pressed() -> void:
	var host_menu = host_menu_scene.instantiate()
	add_child(host_menu)

func _on_join_pressed() -> void:
	var join_menu = join_menu_scene.instantiate()
	add_child(join_menu)

func _on_exit_pressed() -> void:
	get_tree().quit()
