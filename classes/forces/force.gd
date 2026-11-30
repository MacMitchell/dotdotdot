class_name Force extends Node

const ZERO_TOLERANCE = 0.1

var _deceleration:float 
var _angle:float 
var _vector:Vector2 = Vector2.ZERO
var _host:Node

func setup(power:float, angle:float, deceleration:float, host:Node)->void:
	_angle = angle;
	_vector = Vector2(power,0)
	_deceleration = deceleration
	_host = host
	
func apply_force(delta:float)->Vector2:
	_vector.x  = _vector.x - (_deceleration * delta)
	if _vector.x < ZERO_TOLERANCE:
		_host.remove_force(self)
		return Vector2.ZERO
	return _vector.rotated(_angle)
		
	
