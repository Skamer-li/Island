extends Control
class_name CharacterInfoSetter

@export var character_manager : CharacterManager

@export var character_name_label : Label
@export var hp_label : Label
@export var food_label : Label
@export var equipment_label : Label
@export var hidden_items_label : Label

var character : Character

func _ready() -> void:
	character_manager.attach_spawn(_set_character)

func _set_character(character : Character, _key : int) -> void:
	if character.owner_id != multiplayer.get_unique_id():
		return 
	self.character = character
	self.character.attribute_changed.connect(_set_attribute)
	_set_all_attributes()
	
func _set_all_attributes() -> void:
	character_name_label.text = character.character_name
	hp_label.text = _format("Hp", character.hp)
	food_label.text = _format("Food", character.food)
	hidden_items_label.text = _format("Hidden Items", character.hand_items.size())
	equipment_label.text = _format("Equipped Items", character.equipped_items.size())
	

func _set_attribute(attribute_name : String, new_value : Variant):
	match attribute_name:
		"hp": 
			hp_label.text = _format("Hp", new_value)
		"food":
			food_label.text = _format("Food", new_value)
		"hand_items":
			hidden_items_label.text = _format("Hidden Items", new_value.size())
		"equipped_items": 
			equipment_label.text = _format("Equipped Items", new_value.size())


func _format(attribute_name : String, value : Variant) -> String:
	return "%s : %s" % [attribute_name, str(value)]
