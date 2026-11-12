@abstract
extends Node
class_name Spawner

@export var path_to_resources : String = ""

var _spawner : MultiplayerSpawner
var _resources : Dictionary[String, Resource]

signal node_spawned(node : Node)
signal node_despawned(node : Node)

func attach_spawn(callable : Callable):
	node_spawned.connect(callable)
	
func attach_despawn(callable : Callable):
	node_despawned.connect(callable)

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
	_spawner.despawned.connect(node_despawned.emit) # to emit the signal on clients also
	
@abstract
func _spawn(data : Variant)

func _despawn(node : Node) -> void:
	node_despawned.emit(node)
	node.queue_free()
