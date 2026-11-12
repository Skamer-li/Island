extends ItemEffect
class_name FoodEffect

@export var amount : int 

func apply(user: Character, target: Object) -> void:
	(target as Character).add_food(amount)
