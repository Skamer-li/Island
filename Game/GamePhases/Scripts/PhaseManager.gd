extends Node
class_name PhaseManager

@export var initial_phase : Phase

var current_phase : Phase

func _ready() -> void:
	assert(owner is Game, "The Phase Manager can only be a child of Game.")
	assert(get_children().has(initial_phase), "The initial phase must be a child of Phase Manager.")
	
	if not multiplayer.is_server():
		return
	
	for phase_node : Phase in find_children("*", "Phase"):
		phase_node.finished.connect(_transition_to_next_phase)
	
	await (owner as Game).game_ready
	
	current_phase = initial_phase
	_transition_to_next_phase(initial_phase.name)

func _transition_to_next_phase(next_phase : String) -> void:
	if not has_node(next_phase):
		printerr("Phase " + next_phase + " doesn't exist.")
		return 
	
	await get_tree().create_timer(25).timeout # some delay
	
	current_phase.exit()
	current_phase = get_node(next_phase)
	current_phase.enter()
