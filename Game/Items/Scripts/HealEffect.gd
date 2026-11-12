extends ItemEffect
class_name HealEffect

@export var amount : int

func apply(user: Character, target: Object) -> void:
	(target as Character).heal(amount)
