extends Area2D
class_name CardHitbox

@onready var card : Card = owner as Card

func _ready() -> void:
	monitoring = false
