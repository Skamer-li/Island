extends Card
class_name HandCard

func _follow_mouse(delta: float) -> void:
	if not button_pressed: 
		card_manager.set_card_back_in_hand(self)
		return
	var mouse_pos : Vector2 = card_manager.get_local_mouse_position() - grab_offset
	card_manager.adjust_card_index(self)
	move(mouse_pos)
	_rotation_from_movement(delta)

func _process(delta: float) -> void:
	_handle_shadow()
	_follow_mouse(delta)
