extends Card
class_name HandCard

# Spring
const SPRING = 175.0
const DAMP = 10.0
const VELOCITY_MULTIPLIER = 2.0

var displacement : float = 0.0
var spring_velocity : float = 0.0

var velocity : Vector2
var last_pos : Vector2
var grab_offset : Vector2

func _rotation_from_movement(delta : float) -> void:
	velocity = (position - last_pos) / delta
	last_pos = position
	spring_velocity += velocity.normalized().x * VELOCITY_MULTIPLIER
	
	var force = -SPRING * displacement - DAMP * spring_velocity
	spring_velocity += force * delta
	displacement += spring_velocity * delta
	rotate(rad_to_deg(displacement))

func _follow_mouse(delta: float) -> void:
	if not button_pressed: 
		card_manager.set_card_back_in_hand(self)
		return
	var mouse_pos : Vector2 = card_manager.get_local_mouse_position() - grab_offset
	card_manager.adjust_card_index(self)
	move(mouse_pos)
	_rotation_from_movement(delta)

func _on_button_down() -> void:
	grab_offset = card_manager.get_local_mouse_position() - position

func _process(delta: float) -> void:
	_handle_shadow()
	_follow_mouse(delta)
