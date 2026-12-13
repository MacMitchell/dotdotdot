class_name FinishThem extends WeaponBuff

#below this threshold deal this much extra
@export var damage_threshold = 0.3 
@export var execute_mult = 1.3;

func get_damage_mult(target:Node)->float:
	if target.is_in_group(Constants.HAS_ENTITY_BASICS) and (target._health/target.max_health) < damage_threshold:
		print("executing damage ", target._health, "/", target.max_health)
		return execute_mult
	return _damage_mult
