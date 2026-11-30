class_name Shooter extends Enemy

const SIMPLE_SHOOT = preload("res://scenes/weapon/simple_shoot/simple_shoot.tscn")

@onready var navigation_helper: NavigationHelper = $NavigationHelper

@export var attack_range:float = 1000;

var _attacking:bool = false;

func _ready() -> void:
	navigation_helper.setup(self)
	var main_weapon = SIMPLE_SHOOT.instantiate()
	main_weapon.attack_started.connect(attack_started)
	main_weapon.attack_finished.connect(attack_finished)

	weapon_holder.set_main_weapon(main_weapon)
	super._ready()

func should_shoot()->bool:
	if navigation_helper._target != null:
		var distance =navigation_helper._target.global_position - global_position
		return distance.length_squared() < (attack_range * attack_range)
	return false


func _physics_process(delta: float) -> void:
	if(should_shoot()):
		weapon_holder.activate_ability_slot(navigation_helper._target.global_position,Constants.ABILITY_SLOT_MAIN)
		velocity = Vector2.ZERO
	elif(_can_move):
		var target_angle = navigation_helper.get_next_angle().normalized()
		velocity = target_angle * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()
