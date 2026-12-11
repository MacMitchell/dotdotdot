class_name BigMissle extends Weapon

@export var launch_time:float = 1;


var _missle_offset= 250

# Called every frame. 'delta' is the elapsed time since the previous frame.
func attack(target:Vector2)->void:
	Signalub.emit_spawn_missle(team,target,launch_time, get_calculated_damage)
	var rotation_offset = randf_range(0,PI/2)
	var t1 = (Vector2(_missle_offset,_missle_offset)).rotated(PI/2 + rotation_offset) + target
	var t2 = (Vector2(_missle_offset,_missle_offset)).rotated(PI + rotation_offset) + target
	var t3 = (Vector2(_missle_offset,_missle_offset)).rotated(3*PI/2 + rotation_offset) + target
	var t4 = (Vector2(_missle_offset,_missle_offset)).rotated(2*PI + rotation_offset) + target
	Signalub.emit_spawn_missle(team,t1,launch_time, get_calculated_damage)
	Signalub.emit_spawn_missle(team,t2,launch_time, get_calculated_damage)
	Signalub.emit_spawn_missle(team,t3, launch_time, get_calculated_damage)
	Signalub.emit_spawn_missle(team,t4,launch_time, get_calculated_damage)

	emit_attack_finished()
