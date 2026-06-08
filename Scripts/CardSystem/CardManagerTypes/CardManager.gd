extends Control
class_name CardManager

@export_category("Card Spread")
@export var card_spread : CardSpread
@export_category("Type of Cards")
@export var path_to_resources: String
@onready var _card_scene : PackedScene = load("res://Scenes/Card System/Card.tscn")
@export_category("CardManager Size")
@export var max_width := 500.0
@export var top_height := -75.0
@export var max_rotation := -15.0 

var _card_types : Array[CardInfo] 
var _card_script : Script

func _is_card_types_empty() -> bool:
	return _card_types.is_empty() 

func get_card_type(key: String) -> CardInfo:
	return _card_types[key.to_int()]
	
func _add_card_type(card_type: CardInfo) -> void:
	_card_types.append(card_type)

func _pop_card_type(key: String) -> CardInfo:
	return _card_types.pop_at(key.to_int())

func _set_card_script():
	_card_script = Card

func _load_resouces() -> void:
	for file_name in DirAccess.get_files_at(path_to_resources):
		_add_card_type(ResourceLoader.load(path_to_resources + file_name))

func _ready() -> void:
	_load_resouces()
	_set_card_script()
	assert(!_is_card_types_empty(),"There are no card resources loaded. Card cannot be drawn without them")

func spawn_card(card_info : CardInfo) -> void:
	var card = _card_scene.instantiate()
	card.set_script(_card_script)
	card.info = card_info
	add_child(card)

func change_card_index(card : Card, new_index : int) -> void:
	move_child(card,new_index)

func swap_card_indices(card1 : Card, card2: Card) -> void:
	var i1 = card1.get_index()
	var i2 = card2.get_index()
	
	move_child(card1, i2)
	move_child(card2, i1)
	 

func adjust_card_index(card: Card) -> void:
	if get_child_count() > 1:
		var current_index = card.get_index()
		var card_position = card.position
		
		if (current_index + 1) < get_child_count():
			var next_card = get_child(current_index + 1)
			
			if next_card.position.x < card_position.x:
				change_card_index(card, current_index + 1)
				
		if current_index - 1 != -1:
			var previous_card = get_child(current_index - 1)
		
			if previous_card.position.x > card_position.x:
				change_card_index(card, current_index - 1)
		
func _rotation_spread(hand_ratio : float, card : Card) -> void:
	var card_angle = card_spread.card_rotation_spread.sample(hand_ratio)
	card.rotate(max_rotation * card_angle)

func _height_spread(hand_ratio : float, card : Card) -> void:
	var card_y = card_spread.card_height_spread.sample(hand_ratio)
	card.move( Vector2(card.position.x, card_y * top_height))

func _length_spread(hand_ratio : float, card : Card) -> void:
	var card_x = card_spread.card_length_spread.sample(hand_ratio)
	card.move( Vector2(card_x * max_width,card.position.y))

func set_card_back_in_hand(card : Card) -> void:
	var hand_ratio = 0.5
	
	if get_child_count() > 1:
		hand_ratio = float(card.get_index())/float(get_child_count() - 1)
	
	_rotation_spread(hand_ratio,card)
	_length_spread(hand_ratio,card)
	_height_spread(hand_ratio,card)
