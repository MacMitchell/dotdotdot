class_name ArtifactCreator extends Node

const WEAPON_BUFF = preload("uid://bpc0gvu72ib3a")




static func create_weapon_buff(key:String,pos:Vector2)->void:
	match (key):
		'FinishThem': 
			finish_them_creation(pos)
		_:
			assert(false,"invalid creation key")


static func finish_them_creation(pos:Vector2)->void:
	var _execute_threshold = 0.3
	var _exexcute_mult = 1.3
	var finish_them:WeaponBuff = WEAPON_BUFF.instantiate()
	finish_them.get_damage_mult = func(target:Node)->float:
		if(target.is_in_group(Constants.HAS_ENTITY_BASICS) and (target._health/target.max_health) < _execute_threshold):
			return _exexcute_mult
		return finish_them._damage_mult
	Signalub.emit_spawn_weapon_buff_pickup(finish_them,pos)
