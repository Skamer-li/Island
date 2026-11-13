extends Node
class_name Fate

var fate_name : String
var target_character : String 
var escape_symbol : String
var value : int 

func _ready() -> void:
	add_to_group("Fate")

func _init(fate_name : String, target_character : String, escape_symbol : String, value : int) -> void:
	self.fate_name = fate_name
	self.target_character = target_character
	self.escape_symbol = escape_symbol
	self.value = value
