class_name WeaponHolder extends Node2D

signal teleport(pos:Vector2)
signal weapon_change(new_weapon:Weapon, old_weapon:Weapon, slot:int)


var _add_weapon_mode:bool = false;
var _weapon_to_add:Weapon = null
var _main_weapon:Weapon


@export var team:Constants.TEAMS


var _ability_slots:Array[Weapon] = [null,null,null,null]
func set_main_weapon(weapon:Weapon)->void:
	weapon.setup(self, team)
	add_child(weapon)
	_main_weapon = weapon
	
func set_ability_slot(weapon:Weapon, slot:int)->void:
	if(slot == Constants.ABILITY_SLOT_MAIN):
		set_main_weapon(weapon)
	else:
		weapon.setup(self, team)
		add_child(weapon)
		_ability_slots[slot] = weapon


func enable_weapon_pickup(weapon_to_add:Weapon)->void:
	_weapon_to_add = weapon_to_add
	_add_weapon_mode = true

func handle_add_attack(slot:int)->void:
	assert(_weapon_to_add != null,"trying to add a null weapon. DONT LET IT HAPPEN")
	drop_attack(slot)
	set_ability_slot(_weapon_to_add,slot)
	_weapon_to_add = null
	_add_weapon_mode = false


func drop_attack(slot:int)->void:
	var remove_weapon:Weapon = null
	if(slot == Constants.ABILITY_SLOT_MAIN):
		remove_weapon = _main_weapon
		_main_weapon = null
	else:
		remove_weapon = _ability_slots[slot]
		_ability_slots[slot] = null;
	Signalub.emit_spawn_weapon_pickup(remove_weapon,global_position) 
	weapon_change.emit(_weapon_to_add,remove_weapon,slot)

func activate_ability_slot(target:Vector2, slot:int)->void:
	if(_add_weapon_mode):
		handle_add_attack(slot)
	else:
		attack_ability_slot(target, slot)


func attack_main_weapon(target:Vector2)->bool:
	return _main_weapon.activate(target)

func attack_ability_slot(target:Vector2, slot:int)->bool:
	if(slot == Constants.ABILITY_SLOT_MAIN):
		return attack_main_weapon(target)
	if(_ability_slots[slot] != null):
		return _ability_slots[slot].activate(target)
	return false;

func emit_teleport_function(pos:Vector2)->void:
	teleport.emit(pos)
