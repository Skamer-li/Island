extends Mover
class_name CardManager

@export_category("Type of Cards")
@export var path_to_resources : String
@export var _card_scene : PackedScene

@export_category("Spawner")
@export var _spawner : Spawner

var _card_types : Dictionary[String, CardInfo]

var _cards : Dictionary[int, Card]

signal card_spawned(card : Card)
signal card_despawned(card : Card)

func _load_resouces() -> void:
	for file_name in DirAccess.get_files_at(path_to_resources):
		_card_types[file_name.get_basename()] = ResourceLoader.load(path_to_resources + file_name)

func _ready() -> void:
	_load_resouces()
	assert(!_card_types.is_empty(),"There are no card resources loaded. Card cannot be drawn without them")
	
	_spawner.attach_spawn(_spawn_card)
	_spawner.attach_despawn(_despawn_card)

	super()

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

func spawn_card(card_info_key : String, reference_node : Node) -> Card:
	card_info_key = card_info_key.remove_chars(" ")
	assert(_card_types.has(card_info_key), "Wrong card name")
	
	var card : Card = _card_scene.instantiate()
	card.info = _card_types[card_info_key]
	card.reference_node = reference_node
	card.adjust_index_on_pos.connect(adjust_card_index)

	return spawn_object(card)

# Cycle of Misery...
func adjust_card_index(card: Card) -> void:
	if get_child_count() > 1:
		var current_index = card.index
		var card_position = card.position
		
		if (current_index + 1) < get_child_count():
			var next_card = _get_object_by_index(current_index + 1)

			if next_card.position.x < card_position.x:
				change_object_index(card, current_index + 1)
				
		if current_index - 1 != -1:
			var previous_card = _get_object_by_index(current_index - 1)

			if previous_card.position.x > card_position.x:
				change_object_index(card, current_index - 1)
				
