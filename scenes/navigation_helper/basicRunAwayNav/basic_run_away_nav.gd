class_name BasicRunAwayNavigation extends NavigationHelper

signal enter_safe_range

var _safe_range:float = 5000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func create_target()->void:
	print("you should not be setting the target!!!!!")


func setup(parent:Node2D)->void:
	super.setup(parent)
	_parent = parent
	
func set_ranges(safe_range:float)->void:
	_safe_range = safe_range

func get_squared_target_distance()->float:
	return global_position.distance_squared_to(_target.global_position)
	
func get_next_angle()->Vector2:
	if (!is_valid_target(_target)):
		return Vector2.ZERO
	if (global_position.distance_squared_to(_target.global_position) > _safe_range * _safe_range):
		set_target(null)
		enter_safe_range.emit()
		return Vector2.ZERO
	return global_position -  _target.global_position
