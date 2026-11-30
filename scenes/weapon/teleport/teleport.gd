class_name Teleport extends Weapon


func attack(target:Vector2)->void:
	_parent.emit_teleport_function(target)
	emit_attack_finished()
