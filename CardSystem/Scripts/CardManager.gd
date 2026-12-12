extends Control
class_name CardManager

@export_category("Card Spread")
@export var card_spread : CardSpread

@export_category("Type of Cards")
@export var path_to_resources: String
@export var _card_script : Script
@onready var _card_scene : PackedScene = load("res://CardSystem/Scenes/Card.tscn")

@export_category("CardManager Size")
@export var max_width := 500.0
@export var top_height := -75.0
@export var max_rotation := -15.0 

var _card_types : Dictionary[String, CardInfo]

func _load_resouces() -> void:
	for file_name in DirAccess.get_files_at(path_to_resources):
		_card_types[file_name.get_basename()] = ResourceLoader.load(path_to_resources + file_name)

func _ready() -> void:
	_load_resouces()
	assert(!_card_types.is_empty(),"There are no card resources loaded. Card cannot be drawn without them")

func spawn_card(card_info_key : String, reference_node : Node, card_scene := _card_scene) -> Card:
	card_info_key = card_info_key.remove_chars(" ")
	assert(_card_types.has(card_info_key), "Wrong card name")
	var card : Card = card_scene.instantiate()
	card.set_script(_card_script)
	card.info = _card_types[card_info_key]
	card.reference_node = reference_node
	card.set_pos_back.connect(set_card_back_in_hand)
	card.adjust_index_on_pos.connect(adjust_card_index)
	add_child(card)
	return card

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
				move_child(card, current_index + 1)
				
		if current_index - 1 != -1:
			var previous_card = get_child(current_index - 1)
		
			if previous_card.position.x > card_position.x:
				move_child(card, current_index - 1)
		
func _rotation_spread(hand_ratio : float, card : Card) -> void:
	var card_angle = card_spread.card_rotation_spread.sample(hand_ratio)
	card.rotate(max_rotation * card_angle)

func _height_spread(hand_ratio : float, card : Card) -> void:
	var card_y = card_spread.card_height_spread.sample(hand_ratio)
	card.move( Vector2(card.position.x, card_y * top_height))

func _length_spread(hand_ratio : float, card : Card) -> void:
	var card_x = card_spread.card_length_spread.sample(hand_ratio)
	card.move(Vector2(card_x * max_width,card.position.y))

func set_card_back_in_hand(card : Card) -> void:
	var hand_ratio = 0.5
	
	if get_child_count() > 1:
		hand_ratio = float(card.get_index())/float(get_child_count() - 1)
	
	_rotation_spread(hand_ratio,card)
	_length_spread(hand_ratio,card)
	_height_spread(hand_ratio,card)
