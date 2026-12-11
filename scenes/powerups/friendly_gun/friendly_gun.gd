class_name FriendlyGun extends Node2D

const FRIENDLY_GUN_WEAPON = preload("uid://dy6wk7npgg6nm")

@onready var range: Area2D = $Range
@onready var fire_cooldown: Timer = $FireCooldown


@export var damage:float = 5;
@export var bullet_speed:float = 500
@export var base_cooldown:float = 0.25;
@export var increase:float = 2.0;
@export var base_angular_speed:float = 6

var _boss:WeaponHolder = null
var _target:Node2D = null
var _scan:bool = false;
var _team:Constants.TEAMS = Constants.TEAMS.PLAYER
var _my_weapon:FriendlyGunWeapon
var _rotation:float;
var _rotation_base:Vector2 = Vector2(150,0)
var _angular_speed = base_angular_speed

func _ready() -> void:
	fire_cooldown.wait_time = base_cooldown
	Signalub.enemy_died.connect(enemy_died)


func setup_weapon()->void:
	_my_weapon = FRIENDLY_GUN_WEAPON.instantiate()
	_my_weapon.setup(self,_team,_boss._weapon_buffs)
	_boss.connect_weapon(_my_weapon)
	add_child(_my_weapon)


func setup(boss:WeaponHolder)->void:
	_boss = boss
	setup_weapon()

func _process(delta: float) -> void:
	_rotation += delta * _angular_speed
	global_position = _boss.global_position + (_rotation_base.rotated(_rotation))
	if(!EntityUtils.is_valid_enemy_target(_target) && _scan):
		var found_target = set_target()
		if(!found_target):
			reset_scan()
	

func reset_scan()->void:
	_scan = false;
	fire_cooldown.stop()

func reset_cooldown()->void:
	fire_cooldown.wait_time = base_cooldown
	_angular_speed = base_angular_speed


func set_target()->bool:
	var possible_targets =  range.get_overlapping_bodies()
	var test_target = possible_targets.find_custom(EntityUtils.is_valid_enemy_target)
	if test_target != -1:
		_target = possible_targets[test_target]
		return true
	return false


func _on_range_body_entered(body: Node2D) -> void:
	if(!EntityUtils.is_valid_enemy_target(_target)):
		_target = body
	_scan = true
	fire_cooldown.start()


func get_bullet_direction()->Vector2:
	return _target.global_position - global_position


func _on_fire_cooldown_timeout() -> void:
	_my_weapon.activate(_target.global_position)
	fire_cooldown.wait_time = fire_cooldown.wait_time * increase
	_angular_speed = _angular_speed/1.5


func enemy_died(enemy:Enemy)->void:
	reset_cooldown()



func _on_range_area_entered(area: Area2D) -> void:
	if(!EntityUtils.is_valid_enemy_target(_target)):
		_target = area
	_scan = true
	fire_cooldown.start()
