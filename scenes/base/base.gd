#this class need to be at 0,0 of the level tileset
class_name Base extends TileMapLayer
@export var size:int = 5


const BASE_SOURCE_ID:int =1


var _position:Vector2
var _floor_rect:Rect2i
var _used_tiles:Array[BaseTile]

func _ready() -> void:
	add_to_group(Constants.BASE_GROUP)

func setup(floor_rect:Rect2i)->void:
	clear()
	_floor_rect = floor_rect

func get_base_atlas_cord()->Vector2:
	return Vector2(0,0)
	
	
func get_random_unused_tile_cord_local()->BaseTile:
	var filtered = _used_tiles.filter(BaseTile.is_base_tile_empty)
	return filtered.pick_random()
	
func get_used_tile(x:int,y:int)->Variant:
	return _used_tiles[x + (y*size)]
	
func build_base_in_random_location()->void:
	var random_x = randi_range(_floor_rect.position.x,_floor_rect.end.x - size)
	var random_y = randi_range(_floor_rect.position.y,_floor_rect.end.y - size)
	_position = Vector2(random_x,random_y)
	build_base(size, _position)
	


func create_tile(local_vector:Vector2)->BaseTile:
	var new_tile  = BaseTile.new()
	var global_vector = map_to_local(local_vector)
	global_vector = to_global(global_vector)
	new_tile.setup(self,local_vector,global_vector)
	return new_tile
	
#pos is the top left
func build_base(size:int, pos:Vector2)->void:
	var i: int = 0
	var j:int = 0
	while(i < size):
		j= 0
		var new_array = []
		while (j < size):
			var cord = pos + Vector2(i,j)
			set_cell(cord,BASE_SOURCE_ID,get_base_atlas_cord())
			_used_tiles.append(create_tile(cord))
			j += 1
		i += 1
