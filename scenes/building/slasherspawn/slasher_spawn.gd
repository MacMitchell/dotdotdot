class_name SlasherSpawn extends Building

func die()->void:
	spawn_lots()
	super.die()

func spawn_lots()->void:
	for i in range(_spawn_lots_amount):
		marker_rotation.rotate(randf_range(0,PI))
		spawn_slasher()
		
func spawn_slasher()->void:
	Signalub.emit_spawn_slasher(spawn_marker.global_position)



func _on_spawn_timer_timeout() -> void:
	spawn_slasher()
