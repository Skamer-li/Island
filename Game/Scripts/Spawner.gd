@abstract
extends Node
class_name Spawner

@export var path_to_resources : String = ""

var _spawner : MultiplayerSpawner
var _resources : Dictionary[String, Resource]
var _objects : Dictionary[int, Node]

signal node_spawned(node : Node, key : int)
signal node_despawned(node : Node)
signal key_erased(key : int)

func attach_spawn(callable : Callable) -> void:
	node_spawned.connect(callable)
	
func attach_despawn(callable : Callable) -> void:
	node_despawned.connect(callable)
	
func attach_erase(callable : Callable) -> void:
	key_erased.connect(callable)
	
func has(object_key : int) -> bool:
	return _objects.has(object_key)
	
func despawn(node : Node) -> void:
	if not multiplayer.is_server():
		return
	_on_node_despawned(node)
	node.queue_free()

func _load_resouces() -> void:
	if path_to_resources == "":
		return 
	for file_name in DirAccess.get_files_at(path_to_resources):
		_resources[file_name.get_basename()] = ResourceLoader.load(path_to_resources + file_name)

func _ready() -> void:
	_load_resouces()
	_spawner = MultiplayerSpawner.new()
	add_child(_spawner)
	_spawner.spawn_path = self.get_path()
	_spawner.spawn_function = _spawn
	_spawner.despawned.connect(node_despawned.emit) # to emit the signal for the caller also
	
	# add and remove objects
	attach_spawn(_on_node_spawned)
	attach_despawn(_on_node_despawned)

# random key to store objects
func _generate_key() -> int:
	var rand := RandomNumberGenerator.new()
	var key : int
	while true:
		key = rand.randi()
		if not _objects.keys().has(key):
			break
	return key

# this function is called on all peers
@abstract
func _spawn(data : Variant) -> Node

func _on_node_spawned(node : Node, key : int) -> void:
	_objects[key] = node
	
func _on_node_despawned(node : Node) -> void:
	var key = _objects.find_key(node)
	if key == null:
		printerr("The key of the deleted node must be pressent")
		return 
	_objects.erase(key)
	key_erased.emit(key)
