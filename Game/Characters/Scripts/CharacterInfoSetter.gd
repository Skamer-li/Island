extends Control
class_name CharacterInfoSetter

@export var player_name_label : Label
@export var character_name_label : Label
@export var hp_label : Label
@export var power_label : Label
@export var food_label : Label
@export var equipment_label : Label
@export var hidden_items_label : Label

var character : CharacterCard

func initialize(character : CharacterCard, player_name : String):
	# these infos can be left null if they aren't provided
	if (player_name_label != null and player_name != null): 
		player_name_label.text = player_name
		
	self.character = character
	character_name_label.text = character.get_character_name()
		
	character.update_hud.connect(_set_info)
	
	_set_info()

func _set_info():
	hp_label.text = "Hp : " + str(character.hp)
	power_label.text = "Power : " + str(character.strength)
	food_label.text = "Food : " + str(character.food)
	equipment_label.text = "Equipment : " + str(character.equipement.size())
	hidden_items_label.text = "Hidden Items : " + str(character.hand_items.size())
