extends Node

func is_valid_target(target: Variant)->bool: #expect a CharacterBody2D
	return target != null && is_instance_valid(target) != null && target.is_in_group(Constants.TARGETABLE_FRIENDS)

func is_valid_enemy_target(target: Variant)->bool:
	return target != null && is_instance_valid(target) != null && target.is_in_group(Constants.TARGETABLE_ENEMY)


func get_level()->Level:
	return get_tree().get_nodes_in_group(Constants.LEVEL_GROUP)[0]

func find_interactable(i)->bool:
	return i.is_in_group(Constants.INTERACTABLE_GROUP)
