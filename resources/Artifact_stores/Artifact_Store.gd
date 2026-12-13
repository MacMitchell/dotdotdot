class_name ArtifactStore extends Resource


@export var artifacts:Array[Artifact]

var  _weighted_map:Array[int] = []
func _init()->void:
	for i in artifacts.size():
		var rarity:Constants.Artifact_rarity = artifacts[i].rarity
		for j in Constants.Artifact_rarity_ratios[rarity]:
			_weighted_map.append(i)

func get_weight_random_artifact()->Artifact:
	var random_index = _weighted_map.pick_random()
	return artifacts[random_index]
