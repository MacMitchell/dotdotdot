class_name BigEngineer extends Enemy


@export var safe_distance:float = 1500

@onready var nav_agent: BasicRunAwayNavigation = $NavAgent
@onready var build_timer: Timer = $BuildTimer


func _ready() -> void:
	super._ready()
	nav_agent.set_ranges(safe_distance)
	nav_agent.enter_safe_range.connect(safe_again)

func _physics_process(delta: float) -> void:
	super.set_physics_process(delta)
	if(_can_move):
		var target_angle = nav_agent.get_next_angle().normalized()
		velocity = target_angle * speed
	else:
		velocity = Vector2.ZERO
	move_and_slide()


func safe_again()->void:
	print("timer start again")
	build_timer.start()
	



func _on_detect_range_body_entered(body: Node2D) -> void:
	print("in the range, timer stop")
	nav_agent.set_target(body)
	build_timer.stop()


func build_mech()->void:
	Signalub.emit_spawn_big_mech(global_position)
	queue_free()

func _on_build_timer_timeout() -> void:
	build_mech()
