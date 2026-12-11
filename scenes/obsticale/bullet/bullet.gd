class_name Bullet extends CharacterBody2D

const ENEMY_BULLET = preload("res://assets/effects/enemy_bullet.png")
const PLAYER_BULLET = preload("res://assets/effects/player_bullet.png")

@onready var hurt_box: HurtBox = $HurtBox
@onready var enemy_sprite: Sprite2D = $EnemySprite
@onready var player_sprite: Sprite2D = $PlayerSprite


@export var team:Constants.TEAMS
@export var damage:float = 1;

var _direction:Vector2 = Vector2(50,-50)

var _damage_function:Callable   = func(target:Node): return damage

func _ready() -> void:
	hurt_box._damage_function = _damage_function
	hurt_box.team = team
	hurt_box.set_masks()
	hurt_box.deleting_masks()
	if team == Constants.TEAMS.PLAYER:
		enemy_sprite.visible = false
	else:
		player_sprite.visible = false
	add_to_group(Constants.OBSTICALE_GROUP)

	
func _physics_process(delta: float) -> void:
	move_and_slide()
	

func setup(team_in:Constants.TEAMS, pos :Vector2, dir: Vector2, speed:float,damage_function:Callable) -> void:
	team = team_in
	# normalized make it a vector of length 1
	_direction = dir.normalized() * speed
	global_position = pos
	_damage_function = damage_function
	velocity = dir.normalized() * speed


func delete() -> void:
	queue_free()


func _on_hurt_box_area_entered(area: Area2D) -> void:
	delete()


func _on_timer_timeout() -> void:
	delete()
