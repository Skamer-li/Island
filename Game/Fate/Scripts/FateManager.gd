extends CardManager

@onready var _fate_card_scene : PackedScene = load("res://Game/Fate/Scenes/FateCard.tscn")

func spawn_fate_card():
	var card : FateCard = spawn_card("Boar", _fate_card_scene)
	card.setup(6, "Cherpack", "Boards")
