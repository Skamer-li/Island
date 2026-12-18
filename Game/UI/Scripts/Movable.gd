extends Button
class_name Movable

const MOVE_TWEEN_TIME = 0.03
const ROTATION_TWEEN_TIME = 0.05

var tween_pos : Tween
var tween_rot : Tween

var index : int

signal set_pos(Movable)
signal free_object(Movable)

func _ready() -> void:
	assert(get_parent() is Mover, "Movables can only be children of a Mover")

func _process(_delta: float) -> void:
	set_pos.emit(self)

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
