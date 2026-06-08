extends CardManager
class_name StaticCardManager

var _card_types_dic : Dictionary[String, CardInfo]

func _is_card_types_empty() -> bool:
	return _card_types_dic.is_empty() 

func get_card_type(key: String) -> CardInfo:
	return _card_types_dic[key]

func _add_card_type(card_type: CardInfo) -> void:
	_card_types_dic[card_type.name] = card_type

func _pop_card_type(key: String) -> CardInfo:
	var card_info = get_card_type(key)
	_card_types_dic.erase(key)
	return card_info
