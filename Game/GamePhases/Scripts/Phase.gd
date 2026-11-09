extends Control
class_name Phase

@export var next_phase : String

signal finished(next_phase: String)

func enter() -> void:
	pass

func exit() -> void:
	pass
