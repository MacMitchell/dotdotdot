class_name BaseTile extends Node

var _local_pos:Vector2
var _global_pos:Vector2
var _item:Variant
var _base:Base

func setup(my_base:Base, local_pos:Vector2, global_pos:Vector2)->void:
	_base = my_base
	_item  = null
	_local_pos = local_pos
	_global_pos = global_pos
	
func is_empty()->bool:
	return _item == null
	
func set_item(item:Variant)->void:
	_item = item
	_item.destoryed.connect(remove_item)

func remove_item()->void:
	#remove item when destoryed
	_item.destoryed.disconnect(remove_item)
	_item = null

static func is_base_tile_empty(tile)->bool:
	return tile.is_empty()
