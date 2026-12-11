class_name BigSpray extends Weapon

@export var bullet_speed:float = 500
@export var bullets_per_side:int = 8
@export var rotation_step:float = 0.1
@export var spread_speed:float = 0.1

func attack(target:Vector2)->void:
	var shots_fired = 0
	var left_target = target
	var right_target = target;
	var tot_rotation = rotation_step
	while(shots_fired < bullets_per_side):
		right_target = (target - _parent.global_position).rotated(tot_rotation)
		left_target = (target - _parent.global_position).rotated(-tot_rotation)
		await get_tree().create_timer(spread_speed).timeout
		Signalub.emit_spawn_bullet(team,_parent.global_position,left_target,bullet_speed,get_calculated_damage)
		Signalub.emit_spawn_bullet(team,_parent.global_position,right_target,bullet_speed,get_calculated_damage)
		tot_rotation += rotation_step
		shots_fired+= 1
	emit_attack_finished()
