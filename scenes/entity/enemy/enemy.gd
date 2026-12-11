class_name Enemy extends Entity

var _can_move:bool = true
var _currently_attacking:bool = false
@onready var attack_notifier: Sprite2D = $AttackNotifier

func _ready() -> void:
	super._ready()
	add_to_group(Constants.ENEMY_GROUP)
	add_to_group(Constants.TARGETABLE_ENEMY)


func die()->void:
	remove_from_group(Constants.ENEMY_GROUP)
	super.die()
	Signalub.emit_enemy_died(self)



func attack_started()->void:
	_can_move = false
	attack_notifier.visible = true
	_currently_attacking = true
	
func attack_finished()->void:
	_can_move = true
	attack_notifier.visible=false
	_currently_attacking = false
