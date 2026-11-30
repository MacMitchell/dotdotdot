class_name TurretBuilder extends Enemy

@export var build_distance:float = 100
@export var build_time:float = 5

var _target_square:BaseTile
var _building:bool = false
var _current_build_time:float

@onready var build_timer: Timer = $BuildTimer


func _ready() -> void:
	super._ready()
	_current_build_time = build_time

func set_target_square()->void:
	_target_square = get_random_base().get_random_unused_tile_cord_local()

func get_angle_to_square()->Vector2:
	var target_angle =  _target_square._global_pos - global_position
	return target_angle

func _physics_process(delta: float) -> void:
	if _target_square == null:
		set_target_square()
		velocity = Vector2.ZERO
	elif global_position.distance_squared_to(_target_square._global_pos) < build_distance*build_distance:
		velocity = Vector2.ZERO
		building(delta)
	elif(_can_move and _target_square != null):
		velocity = get_angle_to_square().normalized() * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()


func building(delta:float)->void:
	_current_build_time -= delta
	if _current_build_time <= 0:
		build_finish()

func build_finish()->void:
	_current_build_time = build_time
	Signalub.emit_spawn_turret(_target_square)
	_target_square = null
	
