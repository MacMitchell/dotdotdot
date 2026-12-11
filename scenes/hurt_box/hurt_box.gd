class_name HurtBox extends Area2D


@export var damage:float  = 1
@export var team:Constants.TEAMS 

var _damage_function:Callable   = func(target:Node): return damage

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("HURT_BOX_GROUP")
	

func get_damage(target:Node)->float:
	return _damage_function.call(target)

func set_masks()->void:
	#removed since it was causing enamies to try to attack each other. Sets to be on the hitbox layer
	#set_collision_layer_value(Constants.HIT_BOX_MASKS[team],true)
	set_collision_layer_value(Constants.HIT_BOX_LAYERS[team],true)

func deleting_masks()->void:
	set_collision_mask_value(Constants.OTHER_TEAM_DELETE_BOX[team],true)

func attack()->void:
	activate(true)
	await get_tree().create_timer(0.1).timeout
	activate(false)


func activate(status:bool)->void:
	if !status:
		process_mode = Node.PROCESS_MODE_DISABLED
	else:
		process_mode = Node.PROCESS_MODE_INHERIT
