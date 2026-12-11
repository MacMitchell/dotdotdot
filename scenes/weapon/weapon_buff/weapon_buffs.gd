class_name WeaponBuff extends Node2D

var _damage_increase:float =0;
var _damage_mult:float = 1

func get_damage_buff(target:Node)->float:
	return _damage_increase
	
func get_damage_mult(target:Node)->float:
	return _damage_mult
