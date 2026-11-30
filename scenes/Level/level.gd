class_name Level extends Node2D

const BULLET = preload("res://scenes/obsticale/bullet/bullet.tscn")

@onready var walls: TileMapLayer = $Walls
@onready var floor: TileMapLayer = $Floor
@onready var base: Base = $Base

const SOURCE_ID:int = 0
const BASE_SOURCE_ID:int = 1
const NO_PATH_SOURCE_ID:int = 3
const TILE_SIZE:int = 100

var tile_position:Vector2 = Vector2(-10,-10)
var width:int = 20
var height:int = 20


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_tiles(tile_position.x,tile_position.y,width,height)
	add_to_group(Constants.LEVEL_GROUP)
	Signalub.enemy_cleared.connect(next_stage)
	Signalub.clear_nav_tiles.connect(clear_tile_path)
	Signalub.add_nav_tile.connect(add_tile_path)


func expand_level(dir:Vector2,amount:int)->void:
	if dir.x < 0:
		#expand left
		tile_position.x -= amount
		width += amount
	elif dir.x > 0:
		#expand right
		width += amount
	if dir.y < 0:
		#expand top
		tile_position.y -= amount
		height += amount
	elif dir.y > 0:
		#expand down
		height += amount
	create_tiles(tile_position.x,tile_position.y,width,height)


func get_grass_atlas_cord()->Vector2:
	return Vector2(randi_range(0,3),0)


func clear_tiles()->void:
	floor.clear()
	walls.clear()


func create_walls(width:int, height:int)->void:
	var floor_tiles:Rect2i = floor.get_used_rect()	
	
	var top_left:Vector2 =  floor_tiles.position

	
	#top wall
	for i in range(width+2):
		var top_cord:Vector2 = Vector2(top_left.x-1+i,top_left.y-1)
		var bottom_cord:Vector2 = Vector2(top_cord.x,top_left.y+height)
		
		walls.set_cell(top_cord,SOURCE_ID,Vector2(4,0))
		walls.set_cell(bottom_cord,SOURCE_ID,Vector2(4,0))

	#side walls
	for j in range(height):
		var left_cord = Vector2(top_left.x -1,top_left.y+j)
		var right_cord = Vector2(top_left.x +width,left_cord.y)
		
		walls.set_cell(left_cord,SOURCE_ID,Vector2(4,0))
		walls.set_cell(right_cord,SOURCE_ID,Vector2(4,0))


func create_tiles(x:int,y:int, width:int, height:int)->void:
	clear_tiles()
	
	var i: int = 0
	var j:int = 0
	while(i < width):
		while (j < height):
			var cord = Vector2(x+i,y+j)
			floor.set_cell(cord,SOURCE_ID,get_grass_atlas_cord())
			#floor.set_cell(cord,BASE_SOURCE_ID,Vector2(0,0))
			j += 1
		j=0
		i += 1
	
	create_walls(width,height)
	base.setup(floor.get_used_rect())
	base.build_base_in_random_location()


#gets a random spot in the floor
func get_random_vector_in_map()->Vector2:
	var floor_rect:Rect2i = floor.get_used_rect()
	var start = floor_rect.position
	var end = floor_rect.end
	var random_x = randf_range(start.x +3, end.x -3)
	var random_y = randf_range(start.y +3, end.y -3)

	var selected_tile = Vector2i(random_x, random_y)
	var random_tile = to_global(floor.map_to_local(selected_tile))
	return random_tile

func next_stage()->void:
	var expand_dir = Vector2(randi_range(-1,1),randi_range(-1,1))
	expand_level(expand_dir,2)
	Signalub.emit_spawn_slasher(get_random_vector_in_map())
	print("next stage")



func get_clostest_tile_in_map(global_pos:Vector2)->Vector2:
	var tile_cord = floor.local_to_map(floor.to_local(global_pos))
	var possible_rect:Rect2i = floor.get_used_rect()
	if possible_rect.has_point(tile_cord):
		return tile_cord
	#my choppy math to get closesst point, can replace in future
	# current if its outside the bounds, get the closest point
	if tile_cord.x < possible_rect.position.x:
		tile_cord.x = possible_rect.position.x
	elif tile_cord.x > possible_rect.end.x:
		tile_cord.x = possible_rect.end.x-1
	
	if tile_cord.y < possible_rect.position.y:
		tile_cord.y = possible_rect.position.y
	elif tile_cord.y > possible_rect.end.y:
		tile_cord.y = possible_rect.end.y-1
	
	return tile_cord
#converts the given point to one that is in the map
func get_closest_cord_in_map(pos:Vector2, get_corner:bool = false)->Vector2:
	var tile_cord = floor.local_to_map(floor.to_local(pos))
	var possible_rect:Rect2i = floor.get_used_rect()
	if possible_rect.has_point(tile_cord):
		return pos
	#my choppy math to get closesst point, can replace in future
	# current if its outside the bounds, get the closest point
	if tile_cord.x < possible_rect.position.x:
		tile_cord.x = possible_rect.position.x
	elif tile_cord.x > possible_rect.end.x:
		tile_cord.x = possible_rect.end.x-1
	
	if tile_cord.y < possible_rect.position.y:
		tile_cord.y = possible_rect.position.y
	elif tile_cord.y > possible_rect.end.y:
		tile_cord.y = possible_rect.end.y-1
	
	
	var global_pos = to_global(floor.map_to_local(tile_cord))
	if(get_corner):
		global_pos -= Vector2(50,50)
	return global_pos


func clear_tile_path_global_pos(pos:Vector2,width:int,height:int)->void:
	var tile = get_clostest_tile_in_map(pos)
	clear_tile_path(tile.x,tile.y,width,height)

func clear_tile_path(pos_x:int, pos_y:int,width:int,height:int)->void:
	var i = 0
	var j = 0
	while(i < width):
		while (j < height):
			var cord = Vector2(pos_x+i,pos_y+j)
			floor.set_cell(cord,NO_PATH_SOURCE_ID,floor.get_cell_atlas_coords(cord))
			j += 1
		j=0
		i += 1
		
func add_tile_path(pos_x:int, pos_y:int,width:int,height:int)->void:
	var i = 0
	var j = 0
	while(i < width):
		while (j < height):
			var cord = Vector2(pos_x+i,pos_y+j)
			floor.set_cell(cord,SOURCE_ID,floor.get_cell_atlas_coords(cord))
			j += 1
		j=0
		i += 1
