#this class is meant to only when the enemy gets close, but stop at a certain range

class_name DetectAndAttackNavigation extends NavigationHelper

var _detect_range:float = 1500 #moves toward when in this range
var _attack_range:float = 300 #stops at this range


func create_target()->void:
	print("you should not be setting the target!!!!!")


func setup(parent:Node2D)->void:
	super.setup(parent)
	_parent = parent
	
func set_ranges(detect_range:float, attack_range:float)->void:
	_detect_range = detect_range
	_attack_range = attack_range

func get_squared_target_distance()->float:
	return global_position.distance_squared_to(_target.global_position)
	
func get_next_angle()->Vector2:
	if (!is_valid_target(_target)):
		return Vector2.ZERO
	if (global_position.distance_squared_to(_target.global_position) > _detect_range*_detect_range):
		return Vector2.ZERO
	if (global_position.distance_squared_to(_target.global_position) < _attack_range * _attack_range):
		return Vector2.ZERO
	return _target.global_position- global_position
