extends CardInfo
class_name ItemInfo

enum ItemType {CONSUMABLE, EQUIPEMENT, PLACEABLE, COLLECTIBLE}

@export var type : ItemType
@export var effect : ItemEffect
