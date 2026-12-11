class_name Missle extends Node2D

@export var team:Constants.TEAMS
@export var damage:float = 1;


@onready var hurt_box: HurtBox = $HurtBox
@onready var launch_timer: Timer = $LaunchTimer
@onready var animation_player: AnimationPlayer = $AnimationPlayer

var _launch_time:float = 2
var _damage_function:Callable   = func(target:Node): return damage

func _ready() -> void:
	hurt_box._damage_function = _damage_function
	hurt_box.team = team
	hurt_box.set_masks()
	add_to_group(Constants.OBSTICALE_GROUP)
	launch_timer.wait_time = _launch_time
	launch_timer.start()

func setup(team_in:Constants.TEAMS, launch_time:float,  damage_function:Callable) -> void:
	_damage_function = damage_function
	team = team_in
	_launch_time = launch_time
	

func delete() -> void:
	queue_free()


func _on_launch_timer_timeout() -> void:
	animation_player.play("attack")
