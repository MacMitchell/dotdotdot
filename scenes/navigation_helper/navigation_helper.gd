class_name NavigationHelper extends Node2D

var _parent:Node2D = null
var _target:Node2D = null;

func is_valid_target(target: Variant)->bool: #expect a CharacterBody2D
	return target != null && is_instance_valid(target) != null && target.is_in_group(Constants.TARGETABLE_FRIENDS)

func create_target()->void:
	if  get_tree().get_nodes_in_group(Constants.TARGETABLE_FRIENDS).size() > 0:
		_target = get_tree().get_nodes_in_group(Constants.TARGETABLE_FRIENDS).pick_random()

func set_target(target:Node2D)->void:
	_target = target

func setup(parent:Node2D)->void:
	_parent = parent
	
	
func get_next_angle()->Vector2:
	if (!is_valid_target(_target)):
		create_target()
	if (is_valid_target(_target)):
		return (_target.global_position - global_position)
	return Vector2.ZERO
