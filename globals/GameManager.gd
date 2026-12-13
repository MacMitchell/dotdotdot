extends Node

var artifact_store:ArtifactStore;
const ALL_ARTIFACTS = preload("uid://n1ljy7cvljdh")

var difficulty_level: int = 5;


func _ready() -> void:
	artifact_store = ALL_ARTIFACTS
	artifact_store._init()
	Signalub.enemy_died.connect(enemy_died)
	Signalub.enemy_cleared.connect(enemy_cleared)
	Signalub.request_artifact_spawn.connect(create_artifact)
	
func enemy_died(enemy:Enemy)->void:
	var enemies_left = get_tree().get_nodes_in_group(Constants.ENEMY_GROUP).size()
	if enemies_left == 0:
		Signalub.emit_enemy_cleared()
		
func enemy_cleared()->void:
	difficulty_level += 2


func create_artifact(pos:Vector2)->void:
	var to_create:Artifact = artifact_store.get_weight_random_artifact()
	to_create.create(pos)
	
