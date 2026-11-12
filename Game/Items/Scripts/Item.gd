extends Node
class_name Item

var owner_name : String
var info : ItemInfo

func _init(owner_name : String, info : ItemInfo) -> void:
	self.owner_name = owner_name
	self.info = info
