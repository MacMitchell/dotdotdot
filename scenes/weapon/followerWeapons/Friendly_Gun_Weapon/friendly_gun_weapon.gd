class_name FriendlyGunWeapon extends Weapon

@export var bullet_speed:float = 1000

func attack(target:Vector2)->void:
	var direction = target - _parent.global_position
	Signalub.emit_spawn_bullet(team,_parent.global_position,direction,bullet_speed,get_calculated_damage)
	emit_attack_finished()
