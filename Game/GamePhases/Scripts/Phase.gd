@abstract
extends Node
class_name Phase

@export var next_phase : String

signal finished(next_phase: String)

@abstract
func enter() -> void

func exit() -> void:
	pass
