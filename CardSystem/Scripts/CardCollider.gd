extends Area2D
class_name CardCollider

@export var card : Card

func get_target() -> CardHitbox:
	var overlapping_hitboxes := get_overlapping_hitboxes()
	if overlapping_hitboxes.size() == 0:
		return null
	
	var nearest_hitbox = overlapping_hitboxes.pop_front()
	var best_distance := get_distance_to_hitbox(nearest_hitbox)
	
	for hitbox : CardHitbox in overlapping_hitboxes:
		var distance = get_distance_to_hitbox(hitbox)
		if distance < best_distance:
			best_distance = distance
			nearest_hitbox = hitbox

	return nearest_hitbox

func get_overlapping_hitboxes() -> Array[CardHitbox]:
	var overlapping_hitboxes : Array[CardHitbox] = []
	for area in get_overlapping_areas():
		if area is CardHitbox and (area as CardHitbox).card != card:
			overlapping_hitboxes.append(area)
	return overlapping_hitboxes
	
func get_distance_to_hitbox(hitbox : CardHitbox) -> float:
	return global_position.distance_to(hitbox.global_position)
