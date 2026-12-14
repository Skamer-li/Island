extends Button
class_name Card

const MAX_OFFSET_SHADOW = 25
const MAX_SIZE = Vector2(1.1,1.1)
const NORMAL_SIZE = Vector2.ONE
const SELECTED_CARD_Z = 10
const FOCUS_TWEEN_TIME = 0.2
const MOVE_TWEEN_TIME = 0.03
const ROTATION_TWEEN_TIME = 0.05
const DISSOLVE_TWEEN_TIME = 0.2

@export var info : CardInfo

@onready var texture : TextureRect = $Texture
@onready var shadow : TextureRect = $Shadow
@onready var hitbox : CardHitbox = %Hitbox
@onready var collider : CardCollider = %Collider

var tween_pos : Tween
var tween_rot : Tween
var tween_focus : Tween
var tween_dissolve : Tween

var effect : Effect

var index : int

# used to connect signals and check info for ui interactions with logical script the ui component reffers
var reference_node : Node 

signal set_pos_back(Card)
signal index_free(int)
signal adjust_index_on_pos(Card)
signal apply(source_card : Card, destination_card : Card)

func _ready() -> void:
	print("Card._ready on ", name, " | info = ", info, " | texture node = ", texture)
	# Code expects Card Manager to be a parent of the cards, if you want to change it, notify me (@UglRar)	
	assert(get_parent() is CardManager, "Cards can only be children of a hand node")
	assert(info)
	
	self.scale = NORMAL_SIZE
	info.texture.get_class()
	texture.texture = info.texture
	shadow.texture = info.texture
	position = Vector2.ZERO

func _process(_delta: float) -> void:
	_handle_shadow()
	set_pos_back.emit(self)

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
	z_index += SELECTED_CARD_Z
	
func _on_mouse_exited() -> void:
	_decrease_size()
	z_index -= SELECTED_CARD_Z

func _update_dissolve(value : float) -> void:
	material.set_shader_parameter("dissolve_value",value)

func _dissolve() -> void:
	if tween_dissolve:
		tween_dissolve.kill()
	
	tween_dissolve = create_tween()
	tween_dissolve.tween_method(_update_dissolve, 1.0, 0.0, DISSOLVE_TWEEN_TIME)

func _on_button_up() -> void:
	var target : CardHitbox = collider.get_target()
	if target == null:
		return
	apply.emit(self, target.card)
	print("APPLY %s to %s" % [self.name, target.card.name])

func discard() -> void:
	_dissolve()
	await tween_dissolve.finished
	index_free.emit(index)
	self.queue_free()
		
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
