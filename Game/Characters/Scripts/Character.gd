extends Synchronizable
class_name Character

const DEFAULT_FOOD := 4

# constant values 
var info : CharacterInfo
var owner_id : int

var character_name : String:
	get():
		return info.name
		
var strength : int:
	get():
		return info.strength

var max_hp : int:
	get():
		return info.strength

#synced values
var hp : int: 
	set(value):
		value = _map(value, 0, max_hp)
		if value == hp:
			return
		hp = value
		attribute_changed.emit("hp", hp)
		if hp == 0:
			died.emit()

var food : int: 
	set(value):
		value = maxi(value, 0)
		if value == food:
			return
		food = value
		attribute_changed.emit("food", food)

var location : String: 
	set(value):
		if value == location:
			return
		location = value
		attribute_changed.emit("location", location)

var hand_items : Array[String] = []:
	set(value):
		if value == hand_items:
			return
		hand_items = value
		attribute_changed.emit("hand_items", hand_items)

var equipped_items : Array[String] = []:
	set(value):
		if value == equipped_items:
			return
		equipped_items = value
		attribute_changed.emit("equipped_items", equipped_items)

signal attribute_changed(attribute_name : String, new_value : Variant)
signal died

func is_alive() -> bool:
	return hp > 0
	
func take_damage(amount : int) -> void:
	assert(amount > 0, "Invalid damage amount.")
	if !multiplayer.is_server() or amount <= 0:
		return
	hp -= amount
	
func heal(amount : int) -> void:
	assert(amount > 0, "Invalid heal amount.")
	if !multiplayer.is_server() or amount <= 0:
		return
	hp += amount

func add_food(amount : int) -> void:
	assert(amount > 0, "Invalid food amount.")
	if !multiplayer.is_server() or amount <= 0:
		return
	food += amount

# spends food, if there isn't enough, the character starves (1 dmg)
func consume_food(amount : int) -> void:
	assert(amount >= 0, "Invalid food amount.")
	if !multiplayer.is_server() or amount < 0 :
		return
	if food >= amount:
		food -= amount
	else:
		take_damage(1)

func change_location(new_location : String) -> void:
	assert(Globals.LOCATIONS.has(new_location), "Invalid location.")
	if !multiplayer.is_server():
		return
	location = new_location
	
func add_item(item : String) -> void:
	if not multiplayer.is_server():
		return
	var items := hand_items.duplicate()
	items.append(item)
	hand_items = items
	
func remove_item(item : String) -> void:
	if not multiplayer.is_server() or not hand_items.has(item):
		return 
	var items := hand_items.duplicate()
	items.erase(item)
	hand_items = items
	
func equip_item(item : String) -> void:
	if not multiplayer.is_server() or not hand_items.has(item):
		return 
	remove_item(item)
	var items := equipped_items.duplicate()
	items.append(item)
	equipped_items = items
	
func unequip_item(item : String) -> void:
	if not multiplayer.is_server() or not equipped_items.has(item):
		return 
	var items := equipped_items.duplicate()
	items.erase(item)
	equipped_items = items
	add_item(item)

func _ready() -> void:
	add_to_group("Characters")
	
func _init(owner_id : int, info : CharacterInfo, location : String, food : int = DEFAULT_FOOD) -> void:
	self.info = info # must be set first because of dependencies
	self.owner_id = owner_id
	
	self.hp = max_hp
	self.food = food
	self.location = location
	
	super([".:hp", ".:food", ".:location", ".:hand_items", ".:equipped_items"])

func _map(value : int, min : int, max : int) -> int:
	if value < min:
		return min
	elif value > max:
		return max
	else:
		return value
