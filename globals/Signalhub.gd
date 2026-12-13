extends Node

#global player signals
signal player_weapon_equip(weapon:Weapon, slot:int)
signal player_select_ability_slot(weapon:Weapon)
signal player_weapon_buff_pickup(weapon_buff:WeaponBuff)
signal player_health_change(updated_health:float, max_health:float)

#spawn signals
signal spawn_slasher(pos:Vector2)
signal spawn_big_mech(pos:Vector2)
signal spawn_turret(base_tile:BaseTile)

#pickup spawns
signal spawn_weapon_pickup(weapon:Weapon, pos:Vector2)
signal spawn_weapon_buff_pickup(weapon_buff:WeaponBuff, pos:Vector2)

#spawn obsticales
signal spawn_bullet(team:Constants.TEAMS, pos:Vector2, direction:Vector2, speed:float, damage_function:Callable)
signal spawn_missle(team:Constants.TEAMS, pos:Vector2, launch_time:float, damage_function:Callable)

#spawn buildings
signal spawn_slasher_spawner(global_pos:Vector2, tile_pos_x, tile_pos_y)


#level signals
signal clear_nav_tiles(pos_x:int, pos_y:int, width:int, height:int)
signal add_nav_tile(pos_x:int, pos_y:int, width:int, height:int)

signal enemy_died(enemy:Enemy)

#level manager
signal enemy_cleared()
signal request_artifact_spawn(pos:Vector2)


func emit_player_weapon_equip(weapon:Weapon, slot:int)->void:
	player_weapon_equip.emit(weapon,slot)

func emit_player_select_ability_slot(weapon:Weapon)->void:
	player_select_ability_slot.emit(weapon)

func emit_player_weapon_buff_pickup(weapon_buff: WeaponBuff)->void:
	player_weapon_buff_pickup.emit(weapon_buff)
	
func emit_player_health_change(updated_health:float, max_health:float)->void:
	player_health_change.emit(updated_health, max_health)
	
	
func emit_spawn_slasher(pos:Vector2)->void:
	spawn_slasher.emit(pos)
	
func emit_spawn_big_mech(pos:Vector2)->void:
	spawn_big_mech.emit(pos)

func emit_spawn_turret(base_tile:BaseTile)->void:
	spawn_turret.emit(base_tile)
	
func emit_spawn_weapon_pickup(weapon:Weapon, pos:Vector2)->void:
	spawn_weapon_pickup.emit(weapon, pos)

func emit_spawn_weapon_buff_pickup(weapon_buff:WeaponBuff, pos:Vector2)->void:
	spawn_weapon_buff_pickup.emit(weapon_buff, pos)

func emit_spawn_bullet(team:Constants.TEAMS, pos:Vector2, direction:Vector2, speed:float, damage_function:Callable)->void:
	spawn_bullet.emit(team,pos,direction,speed,damage_function)

func emit_spawn_missle(team:Constants.TEAMS, pos:Vector2, launch_time:float, damage_function:Callable)->void:
	spawn_missle.emit(team, pos, launch_time,damage_function)
	
func emit_spawn_slasher_spawn(global_pos:Vector2,tile_pos_x, tile_pos_y)->void:
	spawn_slasher_spawner.emit(global_pos,tile_pos_x, tile_pos_y)	

func emit_clear_nav_tiles(pos_x:int, pos_y:int, width:int, height:int)->void:
	clear_nav_tiles.emit(pos_x,pos_y,width,height)

func emit_add_nav_tile(pos_x:int, pos_y:int, width:int, height:int)->void:
	add_nav_tile.emit(pos_x, pos_y, width, height)

func emit_enemy_died(enemy:Enemy)->void:
	enemy_died.emit(enemy)

func emit_enemy_cleared()->void:
	enemy_cleared.emit()

func emit_request_artifact_spawn(pos:Vector2)->void:
	request_artifact_spawn.emit(pos)
