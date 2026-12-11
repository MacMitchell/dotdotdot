extends Node2D

const SLASHER = preload("res://scenes/entity/enemy/slasher/slasher.tscn")
const BIG_MECH = preload("uid://b6uet2lec8r7f")
const BULLET = preload("res://scenes/obsticale/bullet/bullet.tscn")
const MISSLE = preload("uid://cf2op7eaw5t1e")
const TURRET = preload("uid://dtih4rdm2mitb")
const SLASHER_SPAWN = preload("uid://csyym10w4qqx6")
const ABILITY_PICKUP = preload("uid://7udtvfrsyita")
const WEAPON_BUFF_PICKUP = preload("uid://c2iq71b2iegt5")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signalub.spawn_slasher.connect(spawn_slasher)
	Signalub.spawn_big_mech.connect(spawn_big_mech)
	Signalub.spawn_turret.connect(spawn_turret)
	Signalub.spawn_weapon_pickup.connect(spawn_weapon_pickup)
	Signalub.spawn_weapon_buff_pickup.connect(spawn_weapon_buff_pickup)
	Signalub.spawn_bullet.connect(spawn_bullet)
	Signalub.spawn_missle.connect(spawn_missle)
	Signalub.spawn_slasher_spawner.connect(spawn_slasher_spawner)
	
	

func spawn_slasher(pos:Vector2)->void:
	var new_slasher = SLASHER.instantiate()
	new_slasher.global_position = pos
	add_child(new_slasher)
	

func spawn_big_mech(pos:Vector2)->void:
	var new_big_mech:BigMech = BIG_MECH.instantiate()
	new_big_mech.global_position = pos
	add_child(new_big_mech)

func spawn_turret(base_tile:BaseTile)->void:
	var new_turret:Turret = TURRET.instantiate()
	base_tile.set_item(new_turret)
	new_turret.global_position = base_tile._global_pos
	add_child(new_turret)

func spawn_weapon_pickup(weapon:Weapon, pos:Vector2)->void:
	var new_weapon_pickup = ABILITY_PICKUP.instantiate()
	new_weapon_pickup.setup(weapon)
	new_weapon_pickup.global_position = pos
	add_child(new_weapon_pickup)

func spawn_weapon_buff_pickup(weapon_buff:WeaponBuff, pos:Vector2)->void:
	var new_weapon_buff_pickup:WeaponBuffPickup = WEAPON_BUFF_PICKUP.instantiate()
	new_weapon_buff_pickup.setup(weapon_buff)
	new_weapon_buff_pickup.global_position = pos 
	add_child(new_weapon_buff_pickup)

func spawn_bullet(team:Constants.TEAMS, pos:Vector2, direction:Vector2, speed:float, damage_function:Callable)->void:
	var new_bullet = BULLET.instantiate()
	new_bullet.setup(team,pos,direction,speed,damage_function)
	add_child(new_bullet)
	
func spawn_missle(team:Constants.TEAMS, pos:Vector2, launch_time:float,  damage_function:Callable)->void:
	var new_missle:Missle = MISSLE.instantiate()
	new_missle.setup(team, launch_time,  damage_function)
	new_missle.global_position = pos
	add_child(new_missle)


func spawn_slasher_spawner(global_pos:Vector2, tile_pos_x:int, tile_pos_y:int)->void:
	var new_spawner:SlasherSpawn = SLASHER_SPAWN.instantiate()
	Signalub.emit_clear_nav_tiles(tile_pos_x,tile_pos_y, new_spawner.grid_width, new_spawner.grid_height)
	new_spawner.global_position = global_pos
	new_spawner.set_tile(tile_pos_x,tile_pos_y)
	add_child(new_spawner)
