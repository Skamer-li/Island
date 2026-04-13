extends Button
class_name Card

const MAX_OFFSET_SHADOW = 25
const MAX_SIZE = Vector2(1.1,1.1)
const NORMAL_SIZE = Vector2.ONE
const SELECTED_CARD_Z = 10
const UNSELECTED_CARD_Z = 0
const FOCUS_TWEEN_TIME = 0.2
const MOVE_TWEEN_TIME = 0.03
const ROTATION_TWEEN_TIME = 0.05
# Spring
const SPRING = 175.0
const DAMP = 10.0
const VELOCITY_MULTIPLIER = 2.0

var displacement : float = 0.0
var spring_velocity : float = 0.0

@export var info : CardInfo

@onready var texture : TextureRect = $Texture
@onready var shadow : TextureRect = $Shadow

var card_manager : CardManager

var grab_offset : Vector2
var tween_pos : Tween
var tween_rot : Tween
var tween_focus : Tween
var velocity : Vector2
var last_pos : Vector2
var effect : Effect

func _ready() -> void:
	# Code expects Hand to be a parent of the cards, if you want to change it, notify me (@UglRar)
	assert(get_parent() is CardManager, "Cards can only be children of a hand node")
	card_manager = get_parent()
	self.scale = NORMAL_SIZE
	info.texture.get_class()
	texture.texture = info.texture
	shadow.texture = info.texture
	position = Vector2.ZERO

func _process(delta: float) -> void:
	_handle_shadow()
	_follow_mouse(delta)
	

func _handle_shadow() -> void:
	var center : Vector2 = get_viewport_rect().size / 2.0
	var distance : float = global_position.x - center.x
	
	shadow.position.x = lerp(0.0, -sign(distance) * MAX_OFFSET_SHADOW, abs(distance/(center.x)))

func _create_tween_focus() -> void:
	if tween_focus and not tween_focus.is_running(): tween_focus.kill()
	tween_focus = create_tween().set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_ELASTIC)

func _increase_size() -> void:
	_create_tween_focus()
	tween_focus.tween_property(self, "scale", MAX_SIZE, FOCUS_TWEEN_TIME)

func _decrease_size() -> void:
	if button_pressed: return
	_create_tween_focus()
	tween_focus.tween_property(self, "scale", NORMAL_SIZE, FOCUS_TWEEN_TIME)

func _on_mouse_entered() -> void:
	_increase_size()
	z_index = SELECTED_CARD_Z
	
func _on_mouse_exited() -> void:
	_decrease_size()
	z_index = UNSELECTED_CARD_Z

func _follow_mouse(delta: float) -> void:
	if not button_pressed: 
		card_manager.set_card_back_in_hand(self)
		return
	var mouse_pos : Vector2 = card_manager.get_local_mouse_position() - grab_offset
	card_manager.adjust_card_index(self)
	move(mouse_pos)
	_moving_rotate(delta)

func _moving_rotate(delta : float) -> void:
	velocity = (position - last_pos) / delta
	last_pos = position
	spring_velocity += velocity.normalized().x * VELOCITY_MULTIPLIER
	
	var force = -SPRING * displacement - DAMP * spring_velocity
	spring_velocity += force * delta
	displacement += spring_velocity * delta
	rotate(rad_to_deg(displacement))

func move(pos : Vector2) -> void:
	if tween_pos and not tween_pos.is_running():
		tween_pos.kill()
	tween_pos = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween_pos.tween_property(self, "position", pos, MOVE_TWEEN_TIME)

func rotate(angle : float) -> void:
	if tween_rot and not tween_rot.is_running():
		tween_rot.kill()
	tween_rot = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween_rot.tween_property(self, "rotation_degrees", angle, ROTATION_TWEEN_TIME)

func _on_button_down() -> void:
	grab_offset = card_manager.get_local_mouse_position() - position
