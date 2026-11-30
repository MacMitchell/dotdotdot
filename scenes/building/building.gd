class_name Building extends CharacterBody2D


@export var team: Constants.TEAMS;
@export var max_health: float = 10;
@export var grid_width: int = 1
@export var grid_height:int = 1

@onready var hitbox: Area2D = $Hitbox
@onready var marker_rotation: Node2D = $MarkerRotation
@onready var spawn_marker: Marker2D = $MarkerRotation/SpawnMarker


var _health:float;
var _spawn_lots_amount = 3
var _tile_x:int
var _tile_y:int 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_health = max_health
	set_masks()
	if Constants.TEAMS.ENEMY == team:
		add_to_group(Constants.ENEMY_GROUP)


func set_tile(tile_x:int,tile_y:int)->void:
	_tile_x = tile_x 
	_tile_y = tile_y

func _physics_process(delta: float) -> void:
	move_and_slide()


func set_masks()->void:
	hitbox.set_collision_layer_value(Constants.MY_HIT_BOX_LAYER[team],true)
	hitbox.set_collision_mask_value(Constants.MY_HIT_BOX_MASK[team],true)

func die()->void:
	spawn_lots()
	remove_from_group(Constants.ENEMY_GROUP)
	Signalub.emit_enemy_died(global_position)
	Signalub.emit_add_nav_tile(_tile_x,_tile_y,grid_width,grid_height)
	queue_free() 

func _on_hitbox_area_entered(area: Area2D) -> void:
	if area.is_in_group(Constants.HURT_BOX_GROUP):
		print("building is hurting")
		_health -= area.damage
		if _health < 0:
			die()


func spawn_lots()->void:
	for i in range(_spawn_lots_amount):
		marker_rotation.rotate(randf_range(0,PI))
		spawn_slasher()
		
func spawn_slasher()->void:
	Signalub.emit_spawn_slasher(spawn_marker.global_position)



func _on_spawn_timer_timeout() -> void:
	spawn_slasher()
