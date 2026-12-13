class_name WeaponBuff extends Node2D

var _damage_increase:float =0;
var _damage_mult:float = 1

var get_damage_buff:Callable = func(target:Node): return _damage_increase
var get_damage_mult:Callable = func(target:Node): return _damage_mult
