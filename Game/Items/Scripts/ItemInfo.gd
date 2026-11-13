extends Resource
class_name ItemInfo

enum Type {COLLECTIBLE, CONSUMABLE, EQUIPPABLE, PLACEABLE}

@export var item_id : String
@export var type : Type
@export var effects : Array[ItemEffect]
@export var victory_points := 0
