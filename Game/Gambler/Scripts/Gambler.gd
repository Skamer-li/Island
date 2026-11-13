class_name Gambler

var _rand = RandomNumberGenerator.new()

func _init(_seed: int = 0) -> void:
	if _seed != 0:
		_rand.seed = _seed
	else:
		_rand.randomize()
	
func pick_random(array: Array) -> Variant:
	return array[_rand.randi_range(0, len(array) - 1)]
	
func shuffle(array: Array) -> Array:
	var new_array : Array

	for _i in len(array):
		var elem = pick_random(array)
		array.erase(elem)
		new_array.append(elem)

	return new_array
