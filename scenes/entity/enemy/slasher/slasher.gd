class_name Slasher extends Enemy

const SLASH = preload("res://scenes/weapon/slash/slash.tscn")

@onready var nav_agent: DetectAttackAndRetreat = $DetectAttackAndRetreat

func _ready() -> void:
	nav_agent.setup(self)
	nav_agent.set_ranges(1100,10)
	nav_agent.setup_base(get_random_base())
	var main_weapon = SLASH.instantiate()
	main_weapon.attack_started.connect(attack_started)
	main_weapon.attack_finished.connect(attack_finished)

	weapon_holder.set_main_weapon(main_weapon)
	super._ready()

func _physics_process(delta: float) -> void:
	if(_can_move):
		var target_angle = nav_agent.get_next_angle().normalized()
		velocity = target_angle * speed
	else:
		velocity = Vector2.ZERO
	nav_agent.set_nav_agent_velocity(velocity)
	move_and_slide()


func _on_hit_range_area_entered(area: Area2D) -> void:
	var target_position = area.global_position
	weapon_holder.attack_ability_slot(target_position, Constants.ABILITY_SLOT_MAIN)


func _on_detection_range_body_entered(body: Node2D) -> void:
	nav_agent.set_target(body)
