extends Node

var difficulty_level: int = 5;

func _ready() -> void:
	Signalub.enemy_died.connect(enemy_died)
	Signalub.enemy_cleared.connect(enemy_cleared)
	
func enemy_died(pos:Vector2)->void:
	var enemies_left = get_tree().get_nodes_in_group(Constants.ENEMY_GROUP).size()
	if enemies_left == 0:
		Signalub.emit_enemy_cleared()
		
func enemy_cleared()->void:
	difficulty_level += 2
