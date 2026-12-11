extends HandCard
class_name ItemCard

@onready var _card_info := info as ItemCardInfo
@onready var _item := reference_node as Item

signal applied_to_character(item_name : String, character_name : String)

func _ready() -> void:
	super()
	apply.connect(_on_apply)
	# an item can be applied to character or location
	hitbox.set_collision_layer_value(Globals.ITEMS_COLLISION_INDEX, true)
	collider.set_collision_mask_value(Globals.CHARACTERS_COLLISION_INDEX, true)
	collider.set_collision_mask_value(Globals.LOCATIONS_COLLISION_INDEX, true)

func _on_apply(source_card : Card, destination_card : Card) -> void:
	var dest_ref := destination_card.reference_node
	if (dest_ref is Character):
		applied_to_character.emit(_item.item_name, (dest_ref as Character).character_name)
		print(_item.item_name + " to " + (dest_ref as Character).character_name)
