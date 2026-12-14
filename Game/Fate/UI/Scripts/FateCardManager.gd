extends CardManager
class_name FateCardManager

@export var fate_manager : FateManager

@onready var _fate_card_scene : PackedScene = load("res://Game/Fate/UI/Scenes/FateCard.tscn")

var _fate_cards : Dictionary[String, FateCard]

func _ready() -> void:
	super()
	fate_manager.attach_spawn(_spawn_fate_card)
	fate_manager.attach_despawn(_despawn_fate_card)

func _spawn_fate_card(fate : Fate) -> void:
	var fate_card = spawn_card(fate.fate_name, fate, _fate_card_scene)
	_fate_cards[fate.name] = fate_card
	
func _despawn_fate_card(fate : Fate) -> void:
	# Mate... don't use queue free on cards...
	# Discard function is there for a dämn reason
	_fate_cards[fate.name].discard()
	_fate_cards.erase(fate.name)
