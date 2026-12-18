extends Control
class_name Mover

@export_category("Object Spread")
@export var object_spread : ObjectSpread

@export_category("Mover Size")
# less than or 0 is unlimited amount of objects allowed
@export var max_objects := -1
@export var max_width := 500.0
@export var top_height := -75.0
@export var max_rotation := -15.0 

var _object_slots : Array[bool]

func _ready() -> void:
	if max_objects > 0:
		_object_slots.resize(max_objects)
		_object_slots.fill(false)


func _get_first_empty_index() -> int:	
	if max_objects < 0:
		return get_child_count() 
	else:
		for i in range(max_objects):
			if _object_slots[i] == false:
				_object_slots[i] = true
				return i
	return -1

func spawn_object(object : Movable) -> Movable:
	
	object.set_pos.connect(set_object_ipos)
	object.free_object.connect(_free_object)

	var index = _get_first_empty_index()
	if index != -1:
		object.index = index
	else:
		assert(false, "Too many cards in a manager with a limit")
	
	add_child(object)
	return object

func _get_object_by_index(index : int) -> Movable:
	for object in get_children():
		if object.index == index:
			return object
	return null

# swaps card places if the index is already taken
func change_object_index(object: Movable, new_index: int) -> void:
	if (new_index < 0 or (new_index > max_objects and max_objects > 0) or (new_index > get_child_count() and max_objects <= 0)):
		assert(false, "Impossible new index")

	if max_objects > 0:
		if _object_slots[new_index] == false:
			_object_slots[new_index] = true
			_object_slots[object.index] = false
			object.index = new_index
			return
	
	var object2 = _get_object_by_index(new_index)
	
	if object2 != null:
		var temp = object.index
		object.index = object2.index
		object2.index = temp

		move_child(object2, object2.index)
	else:
		object.index = new_index
	move_child(object, object.index)

# Girl that wrote code above and below is a fuckin' idiot

func _rotation_spread(spread_ratio : float) -> float:
	var object_angle = object_spread.object_rotation_spread.sample(spread_ratio)
	return object_angle * max_rotation

func _height_spread(spread_ratio : float) -> float:
	var object_y = object_spread.object_height_spread.sample(spread_ratio)
	return object_y * top_height

func _length_spread(spread_ratio : float) -> float:
	var object_x = object_spread.object_length_spread.sample(spread_ratio)
	return object_x * max_width

func _get_spread_ratio(index : int) -> float:
	var spread_ratio = 0.5
	if max_objects > 1:
		spread_ratio = float(index)/float(max_objects-1)
	elif max_objects < 0 and get_child_count() > 1:
		spread_ratio = float(index)/float(get_child_count() - 1)
	return spread_ratio

func set_object_ipos(object : Movable) -> void:
	var spread_ratio = _get_spread_ratio(object.index)
	object.move( Vector2(_length_spread(spread_ratio), _height_spread(spread_ratio)))
	object.rotate(_rotation_spread(spread_ratio)) 

func _reindex() -> void:
	for object : Movable in get_children():
		change_object_index(object, object.get_index())

func _free_object(object : Movable) -> void:
	var index = object.index
	object.queue_free()
	await object.tree_exited
	if max_objects > 0:
		_object_slots[object.index] = false
	else:
		_reindex()
