extends Control
class_name CardManager

@export_category("Card Spread")
@export var card_length_spread : Curve
@export var card_height_spread : Curve
@export var card_rotation_spread : Curve
@export_category("Type of Cards")
@export var path_to_resources: String

const CARD = preload("res://Scenes/Card System/Card.tscn")
const MAX_HAND_WIDTH = 500.0
const TOP_HEIGHT = -75.0
const MAX_ROTATION = -15 


var card_types : Array[CardInfo] 

func _load_resouces() -> void:
	for file_name in DirAccess.get_files_at(path_to_resources):
		card_types.append(ResourceLoader.load(path_to_resources + file_name))

func _ready() -> void:
	_load_resouces()
	draw_n_cards(5)

func draw_n_cards(amount : int) -> void:
	assert(!card_types.is_empty(),"There are no card resources loaded. Card cannot be drawn without them")
	for _x in amount:
		var card : Card = CARD.instantiate()
		card.info = card_types.pick_random()
		add_child(card)
#Balls
func adjust_card_index(card: Card) -> void:
	if get_child_count() > 1:
		var current_index = card.get_index()
		var card_position = card.position
		if get_child(current_index + 1):
			var next_card = get_child(current_index + 1)
			if next_card.position.x < card_position.x:
				change_card_index(card, current_index + 1)
		if get_child(current_index - 1) && current_index - 1 != -1:
			var previous_card = get_child(current_index - 1)
			if previous_card.position.x > card_position.x:
				change_card_index(card, current_index - 1)
		
func set_card_back_in_hand(card : Card) -> void:
	var hand_ratio = 0.5
	if get_child_count() > 1:
		hand_ratio = float(card.get_index())/float(get_child_count() - 1)
	_rotation_spread(hand_ratio,card)
	_length_spread(hand_ratio,card)
	_height_spread(hand_ratio,card)
	
func change_card_index(card : Card, new_index : int) -> void:
	move_child(card,new_index)

func _rotation_spread(hand_ratio : float, card : Card) -> void:
	var card_angle = card_rotation_spread.sample(hand_ratio)
	card.rotate(MAX_ROTATION * card_angle)

func _height_spread(hand_ratio : float, card : Card) -> void:
	var card_y = card_height_spread.sample(hand_ratio)
	card.move( Vector2(card.position.x, card_y * TOP_HEIGHT))

func _length_spread(hand_ratio : float, card : Card) -> void:
	var card_x = card_length_spread.sample(hand_ratio)
	#var cards_length = card.size.x * card.NORMAL_SIZE.x * (get_child_count()-2)
	#if cards_length > MAX_HAND_WIDTH
	card.move( Vector2(card_x * MAX_HAND_WIDTH,card.position.y))
	#else:
		#card.move( Vector2(card_x * cards_length,card.position.y))
