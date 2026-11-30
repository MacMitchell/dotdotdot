class_name AbilitySelectNode extends Control

@onready var label: Label = $VBoxContainer/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signalub.player_select_ability_slot.connect(player_select_ability_slot)
	
func player_select_ability_slot(weapon:Weapon)->void:
	label.text  = weapon.weapon_name
	
