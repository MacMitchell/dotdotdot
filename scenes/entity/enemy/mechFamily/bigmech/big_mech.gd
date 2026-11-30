class_name BigMech extends Enemy


const BIG_SPRAY = preload("uid://dxk7wu17uxk4v")
const BIG_MISSLE = preload("uid://cmc5hntvnrv1k")
const BIG_STOMP = preload("uid://bm0qk0bhpwwe4")
const BIG_SPRAY_SLOT = 0
const BIG_MISSLE_SLOT = 1

@export var detection_range:float =1500
@export var sprat_range:float = 600 
@export var stomp_range:float = 300

@onready var nav_agent: DetectAndAttackNavigation = $DetectAndAttackNav
@onready var missle_timer: Timer = $MissleTimer
@onready var stomp_timer: Timer = $StompTimer
@onready var spray_timer: Timer = $SprayTimer

var _missle_actual_wait_time:float = 10;
var _spray_actual_wait_time:float = 5;
var _stomp_actual_wait_time:float = 3;
var queue_wait_time:float = 2


func _ready() -> void:
	super._ready()
	nav_agent.setup(self)
	nav_agent.set_ranges(detection_range,stomp_range)
	
	_missle_actual_wait_time = missle_timer.wait_time
	_spray_actual_wait_time = spray_timer.wait_time
	_stomp_actual_wait_time = stomp_timer.wait_time
	set_weapons()
	
	

func set_weapons()->void:
	var main_weapon = BIG_STOMP.instantiate()
	weapon_holder.set_main_weapon(main_weapon)
	main_weapon.attack_started.connect(attack_started)
	main_weapon.attack_finished.connect(attack_finished)
	
	var spray = BIG_SPRAY.instantiate()
	weapon_holder.set_ability_slot(spray,BIG_SPRAY_SLOT)
	spray.attack_started.connect(attack_started)
	spray.attack_finished.connect(attack_finished)
	
	var missle = BIG_MISSLE.instantiate()
	weapon_holder.set_ability_slot(missle, BIG_MISSLE_SLOT)
	missle.attack_started.connect(attack_started)
	missle.attack_finished.connect(attack_finished)

func _physics_process(delta: float) -> void:
	if(_can_move):
		var target_angle = nav_agent.get_next_angle().normalized()
		velocity = target_angle * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func target_found()->void:
	missle_timer.start()
	stomp_timer.start()
	spray_timer.start()

func _on_detect_range_body_entered(body: Node2D) -> void:
	target_found()
	nav_agent.set_target(body)


func _on_missle_timer_timeout() -> void:
	if _currently_attacking:
		missle_timer.wait_time = queue_wait_time
	else:
		missle_timer.wait_time = _missle_actual_wait_time
		if(nav_agent.get_squared_target_distance() < detection_range * detection_range):
			weapon_holder.attack_ability_slot(nav_agent._target.global_position, BIG_MISSLE_SLOT)


func _on_spray_timer_timeout() -> void:
	if _currently_attacking:
		spray_timer.wait_time = queue_wait_time
	else:
		spray_timer.wait_time = _spray_actual_wait_time
		if(nav_agent.get_squared_target_distance() < sprat_range * sprat_range):
			weapon_holder.activate_ability_slot(nav_agent._target.global_position, BIG_SPRAY_SLOT)
			



func _on_stomp_timer_timeout() -> void:
	if _currently_attacking:
		stomp_timer.wait_time = queue_wait_time
	else:
		stomp_timer.wait_time = _stomp_actual_wait_time
		if(nav_agent.get_squared_target_distance() < stomp_range * stomp_range+100):
			weapon_holder.activate_ability_slot(nav_agent._target.global_position, Constants.ABILITY_SLOT_MAIN)
