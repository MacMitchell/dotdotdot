extends Node

#global player signals
signal player_weapon_equip(weapon:Weapon, slot:int)
signal player_select_ability_slot(weapon:Weapon)

#spawn signals
signal spawn_slasher(pos:Vector2)
signal spawn_big_mech(pos:Vector2)
signal spawn_turret(base_tile:BaseTile)


#pickup spawns
signal spawn_weapon_pickup(weapon:Weapon, pos:Vector2)

#spawn obsticales
signal spawn_bullet(team:Constants.TEAMS, pos:Vector2, direction:Vector2, speed:float, damage:float)
signal spawn_missle(team:Constants.TEAMS, pos:Vector2, launch_time:float)

#spawn buildings
signal spawn_slasher_spawner(global_pos:Vector2, tile_pos_x, tile_pos_y)


#level signals
signal clear_nav_tiles(pos_x:int, pos_y:int, width:int, height:int)
signal add_nav_tile(pos_x:int, pos_y:int, width:int, height:int)

signal enemy_died(pos:Vector2)

#level manager
signal enemy_cleared()



func emit_player_weapon_equip(weapon:Weapon, slot:int)->void:
	player_weapon_equip.emit(weapon,slot)

func emit_player_select_ability_slot(weapon:Weapon)->void:
	player_select_ability_slot.emit(weapon)


func emit_spawn_slasher(pos:Vector2)->void:
	spawn_slasher.emit(pos)
	
func emit_spawn_big_mech(pos:Vector2)->void:
	spawn_big_mech.emit(pos)

func emit_spawn_turret(base_tile:BaseTile)->void:
	spawn_turret.emit(base_tile)
	
func emit_spawn_weapon_pickup(weapon:Weapon, pos:Vector2)->void:
	spawn_weapon_pickup.emit(weapon, pos)

func emit_spawn_bullet(team:Constants.TEAMS, pos:Vector2, direction:Vector2, speed:float, damage:float)->void:
	spawn_bullet.emit(team,pos,direction,speed,damage)

func emit_spawn_missle(team:Constants.TEAMS, pos:Vector2, launch_time:float)->void:
	spawn_missle.emit(team, pos, launch_time)
	
func emit_spawn_slasher_spawn(global_pos:Vector2,tile_pos_x, tile_pos_y)->void:
	spawn_slasher_spawner.emit(global_pos,tile_pos_x, tile_pos_y)	

func emit_clear_nav_tiles(pos_x:int, pos_y:int, width:int, height:int)->void:
	clear_nav_tiles.emit(pos_x,pos_y,width,height)

func emit_add_nav_tile(pos_x:int, pos_y:int, width:int, height:int)->void:
	add_nav_tile.emit(pos_x, pos_y, width, height)

func emit_enemy_died(pos:Vector2)->void:
	enemy_died.emit(pos)

func emit_enemy_cleared()->void:
	enemy_cleared.emit()
