extends Control
class_name CardManager

@export_category("Card Spread")
@export var card_spread : CardSpread

@export_category("Type of Cards")
@export var path_to_resources : String
@export var _card_scene : PackedScene

@export_category("Spawner")
@export var _spawner : Spawner

@export_category("CardManager Size")
# less than or 0 is unlimited amount of cards allowed
@export var max_cards := -1
@export var max_width := 500.0
@export var top_height := -75.0
@export var max_rotation := -15.0 

var _card_types : Dictionary[String, CardInfo]
var _card_slots : Array[bool]
var _cards : Dictionary[int, Card]

signal card_spawned(card : Card)
signal card_despawned(card : Card)

func _load_resouces() -> void:
	for file_name in DirAccess.get_files_at(path_to_resources):
		_card_types[file_name.get_basename()] = ResourceLoader.load(path_to_resources + file_name)

func _ready() -> void:
	_load_resouces()
	assert(!_card_types.is_empty(),"There are no card resources loaded. Card cannot be drawn without them")
	
	if max_cards > 0:
		_card_slots.resize(max_cards)
		_card_slots.fill(false)
	
	_spawner.attach_spawn(_spawn_card)
	_spawner.attach_despawn(_despawn_card)
		
func _spawn_card(card_logic : Node, key : int) -> void:
	var card := spawn_card(card_logic.name, card_logic)
	card.name = card_logic.name
	_cards[key] = card
	card_spawned.emit(card)
	
func _despawn_card(card_logic : Node) -> void:
	for key in _cards.keys():
		if _cards[key].reference_node == card_logic:
			card_despawned.emit(_cards[key])
			_cards[key].discard()
			_cards.erase(key)
			return

func _get_first_empty_index() -> int:	
	if max_cards < 0:
		return get_child_count() 
	else:
		for i in range(max_cards):
			if _card_slots[i] == false:
				_card_slots[i] = true
				return i
	return -1

func spawn_card(card_info_key : String, reference_node : Node) -> Card:
	card_info_key = card_info_key.remove_chars(" ")
	assert(_card_types.has(card_info_key), "Wrong card name")
	
	var card : Card = _card_scene.instantiate()
	card.info = _card_types[card_info_key]
	card.reference_node = reference_node
	card.set_pos_back.connect(set_card_back_in_hand)
	card.adjust_index_on_pos.connect(adjust_card_index)
	card.free_card.connect(_free_card)

	var index = _get_first_empty_index()
	if index != -1:
		card.index = index
	else:
		assert(false, "Too many cards in a manager with a limit")
	
	add_child(card)
	return card

func _get_card_by_index(index : int) -> Card:
	for card in get_children():
		if card.index == index:
			return card
	return null
	
# swaps card places if the index is already taken
func change_card_index(card: Card, new_index: int) -> void:
	if (new_index < 0 or (new_index > max_cards and max_cards > 0) or (new_index > get_child_count() and max_cards <= 0)):
		assert(false, "Impossible new index")

	if max_cards > 0:
		if _card_slots[new_index] == false:
			_card_slots[new_index] = true
			_card_slots[card.index] = false
			card.index = new_index
			return
	
	var card2 = _get_card_by_index(new_index)
	
	if card2 != null:
		var temp = card.index
		card.index = card2.index
		card2.index = temp

		move_child(card2, card2.index)
	else:
		card.index = new_index
	move_child(card, card.index)

# Cycle of Misery...
func adjust_card_index(card: Card) -> void:
	if get_child_count() > 1:
		var current_index = card.index
		var card_position = card.position
		
		if (current_index + 1) < get_child_count():
			var next_card = _get_card_by_index(current_index + 1)

			if next_card.position.x < card_position.x:
				change_card_index(card, current_index + 1)
				
		if current_index - 1 != -1:
			var previous_card = _get_card_by_index(current_index - 1)

			if previous_card.position.x > card_position.x:
				change_card_index(card, current_index - 1)
				
# Girl that wrote code above and below is a fuckin' idiot

func _rotation_spread(hand_ratio : float) -> float:
	var card_angle = card_spread.card_rotation_spread.sample(hand_ratio)
	return max_rotation * card_angle

func _height_spread(hand_ratio : float) -> float:
	var card_y = card_spread.card_height_spread.sample(hand_ratio)
	return card_y * top_height

func _length_spread(hand_ratio : float) -> float:
	var card_x = card_spread.card_length_spread.sample(hand_ratio)
	return card_x * max_width

func _get_hand_ratio(index : int) -> float:
	var hand_ratio = 0.5
	if max_cards > 1:
		hand_ratio = float(index)/float(max_cards-1)
	elif max_cards < 0 and get_child_count() > 1:
		hand_ratio = float(index)/float(get_child_count() - 1)
	return hand_ratio

func set_card_back_in_hand(card : Card) -> void:
	var hand_ratio = _get_hand_ratio(card.index)
	card.move( Vector2(_length_spread(hand_ratio), _height_spread(hand_ratio)))
	card.rotate(_rotation_spread(hand_ratio)) 

func _reindex() -> void:
	for card : Card in get_children():
		change_card_index(card, card.get_index())

func _free_card(card : Card) -> void:
	var index = card.index
	card.queue_free()
	await card.tree_exited
	if max_cards > 0:
		_card_slots[card.index] = false
	else:
		_reindex()
