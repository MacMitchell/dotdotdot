class_name Turret extends Enemy

@export var angular_speed = PI/2
@export var detect_range:float = 630

@onready var rotation_point: Node2D = $RotationPoint
@onready var detect_area: Area2D = $DetectArea

const SIMPLE_SHOOT = preload("res://scenes/weapon/simple_shoot/simple_shoot.tscn")

var _aim_position = Vector2(100,0)
var _target:Node2D = null


func _ready() -> void:
	super._ready()
	var main_weapon:SimpleShoot = SIMPLE_SHOOT.instantiate()
	main_weapon.bullet_speed = 500
	main_weapon.cooldown =0.35
	weapon_holder.set_main_weapon(main_weapon)
	
func _process(delta: float) -> void:
	if !EntityUtils.is_valid_target(_target):
		idle(delta)
	elif global_position.distance_squared_to(_target.global_position) > detect_range * detect_range:
		_target = null
		var success = find_new_target()
		if success:
			rotate_to_aim(delta)
			fire()
		else:
			target_lost()
	else:
		rotate_to_aim(delta)
		fire()

func find_new_target()->bool:
	var possible_targets =  detect_area.get_overlapping_bodies()
	var test_target = possible_targets.find_custom(EntityUtils.is_valid_target)
	if test_target != -1:
		_target = possible_targets[test_target]
		return true
	return false
	

func rotate_to_aim(delta)->void:
	var dest_angle = get_angle_to(_target.global_position)
	var curr_angle = rotation_point.rotation
	var difference = dest_angle - curr_angle

	if abs(difference) < angular_speed*delta:
		rotation_point.rotation= dest_angle
	else:
		rotation_point.rotation = rotate_toward(curr_angle,dest_angle,delta *angular_speed)
	
func fire()->void:
	var rotation_offset = randf_range(-PI/10,PI/10)
	var temp_aim_position = (_aim_position).rotated(rotation_point.rotation+rotation_offset) + global_position
	weapon_holder.activate_ability_slot(temp_aim_position,Constants.ABILITY_SLOT_MAIN)

func idle(delta)->void:
	rotation_point.rotate(angular_speed/7*delta)
	
func target_lost()->void:
	attack_notifier.visible = false

func target_found()->void:
	attack_notifier.visible=true


func _on_area_2d_body_entered(body: Node2D) -> void:
	target_found()
	_target = body
