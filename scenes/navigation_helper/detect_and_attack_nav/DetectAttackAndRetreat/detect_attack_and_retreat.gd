class_name DetectAttackAndRetreat extends DetectAndAttackNavigation


@onready var nav_agent: NavigationAgent2D = $NavAgent


var _base:Base = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func setup_base(base:Base)->void:
	_base = base 
	
func set_nav_agent_velocity(vel:Vector2)->void:
	nav_agent.velocity = vel

func return_to_base()->void:
	var base_tile:BaseTile = _base.get_random_unused_tile_cord_local()
	nav_agent.target_position=base_tile._global_pos	


func get_next_angle()->Vector2:
	if (!is_valid_target(_target)):
		return_to_base()
	elif (global_position.distance_squared_to(_target.global_position) > _detect_range*_detect_range):
		return_to_base()
	elif (global_position.distance_squared_to(_target.global_position) < _attack_range * _attack_range):
		return Vector2.ZERO
	else:
		nav_agent.target_position = _target.global_position
	return nav_agent.get_next_path_position() - global_position
