class_name AbilityPickUp extends Interactable


@onready var label: Label = $Label


var _my_weapon:Weapon = null


func _ready() -> void:
	super._ready()
	label.text = _my_weapon.weapon_name

func interact(_interacter:Node)->void:
	if _interacter.is_in_group(Constants.PLAYER_GROUP):
		_interacter.start_weapon_pickup(_my_weapon)
		queue_free();



func setup(weapon:Weapon)->void:
	_my_weapon  = weapon
	
