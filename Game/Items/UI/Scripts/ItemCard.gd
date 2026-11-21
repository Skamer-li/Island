extends HandCard
class_name ItemCard

@onready var _card_info := info as ItemCardInfo
@onready var _item := reference_node as Item

func _ready() -> void:
	super()
	# an item can be applied to character or location
	hitbox.set_collision_layer_value(Globals.ITEMS_COLLISION_INDEX, true)
	collider.set_collision_mask_value(Globals.CHARACTERS_COLLISION_INDEX, true)
	collider.set_collision_mask_value(Globals.LOCATIONS_COLLISION_INDEX, true)
