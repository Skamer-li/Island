extends Area2D
class_name CardCollider

@onready var card : Card = owner as Card

func _ready() -> void:
	monitorable = false

func get_target() -> CardHitbox:
	var nearest : CardHitbox = null
	var nearest_distance : float

	for area in get_overlapping_areas():
		var hitbox := area as CardHitbox
		if hitbox.card == card: # check for the the object itself
			continue
		var distance := global_position.distance_to(hitbox.global_position)
		if nearest == null or distance < nearest_distance:
			nearest = hitbox
			nearest_distance = distance

	return nearest
