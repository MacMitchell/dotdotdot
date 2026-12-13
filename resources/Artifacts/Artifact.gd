class_name Artifact extends Resource

@export var name:String = "Please give me a name"
@export var description:String = "Enter a good descript :^)"
@export var type:Constants.Artifact_Types
@export var key:String = "NEED A KEY"
@export var rarity:Constants.Artifact_rarity = Constants.Artifact_rarity.common

func create(pos:Vector2):
	match type:
		Constants.Artifact_Types.weapon_buff:
			ArtifactCreator.create_weapon_buff(key,pos)
		_:
			assert(false,"invalid weapon type")
