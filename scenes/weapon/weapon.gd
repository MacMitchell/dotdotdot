class_name Weapon extends Node2D


signal attack_finished; 
signal attack_started; 

@onready var cooldown_timer: Timer = $cooldownTimer
@onready var hurt_box: HurtBox = $HurtBox

@export var damage: float = 5;
@export var cooldown:float = 1;
@export var _use_cool_down_timer:bool = true; # in case children really done want
@export var team:Constants.TEAMS 
@export var weapon_name:String = "Weapon"


var _off_cooldown:bool = true;
var _parent;
var _buffs:Array[WeaponBuff] = []

func _ready() -> void:
	cooldown_timer.wait_time = cooldown;
	hurt_box.damage = damage
	hurt_box.team = team
	hurt_box.set_masks()
	hurt_box._damage_function = get_calculated_damage

func setup(parent:Node2D, team_in:Constants.TEAMS, buffs:Array[WeaponBuff] = [])->void:
	_parent = parent
	team = team_in
	_buffs = buffs

func set_buffs(buffs:Array[WeaponBuff])->void:
	_buffs = buffs
	
func add_buff(buff:WeaponBuff)->void:
	_buffs.append(buff)
	
func remove_buff(buff:WeaponBuff)->bool:
	var beforeSize = _buffs.size()
	_buffs.erase(buff)
	return beforeSize != _buffs.size()

func get_cooldown_left()->float:
	return cooldown_timer.time_left

func get_total_cooldown()->float:
	return cooldown

func get_calculated_damage(target:Node)->float:
	var damage_mult:float = 1;
	var damage_add:float = 0;
	for buff:WeaponBuff in  _buffs :
		damage_mult *= buff.get_damage_mult.call(target)
		damage_add += buff.get_damage_buff.call(target)
	var total_damage = (damage + damage_add) * damage_mult 
	return  total_damage
		
		
func get_damage()->float:
	return damage

func start_timer()->void:
	cooldown_timer.start()

# return whether it can activate 
func activate(target:Vector2)->bool:
	if _off_cooldown:
		emit_attack_started()
		if(_use_cool_down_timer):
			start_timer()
			_off_cooldown = false
		attack(target)
		return true
	else:
		return false

func attack(target:Vector2)->void:
	print("NOT IMPLEMENTED ATTACK")


func _on_cooldown_timer_timeout() -> void:
	if(_use_cool_down_timer):
		_off_cooldown = true;

func get_attack_angle(target:Vector2)->float:
	return (target - _parent.global_position).angle()

func emit_attack_finished()->void:
	attack_finished.emit()

func emit_attack_started()->void:
	attack_started.emit()
