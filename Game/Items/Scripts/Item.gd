extends Node
class_name Item

var owner_id : int
var info : ItemInfo

var item_name : String:
	get():
		return info.item_id

func _init(owner_id : int, info : ItemInfo) -> void:
	self.owner_id = owner_id
	self.info = info
