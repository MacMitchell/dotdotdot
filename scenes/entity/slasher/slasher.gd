extends Enemy

const SLASH = preload("res://scenes/weapon/slash/slash.tscn")

@onready var navigation_helper: NavigationHelper = $NavigationHelper

func _ready() -> void:
	navigation_helper.setup(self)
	var main_weapon = SLASH.instantiate()

	weapon_holder.set_main_weapon(main_weapon)
	super._ready()

func _physics_process(delta: float) -> void:
	if(_can_move):
		var target_angle = navigation_helper.get_next_angle().normalized()
		velocity = target_angle * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()


func _on_hit_range_area_entered(area: Area2D) -> void:
	var target_position = area.global_position
	weapon_holder.attack_main_weapon(target_position)
