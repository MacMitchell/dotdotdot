class_name BigStomp extends Weapon

@onready var animation_player: AnimationPlayer = $AnimationPlayer


func attack(target:Vector2)->void:
	rotation = get_attack_angle(target)
	animation_player.play("attack")
	


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	emit_attack_finished()
