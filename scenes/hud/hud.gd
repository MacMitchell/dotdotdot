extends Control

@onready var select_layout: HBoxContainer = $"MainMargin/Ability Margin/VBoxContainer/SelectLayout"

func _ready() -> void:
	Signalub.player_select_ability_slot.connect(player_select_ability_slot)
	Signalub.player_weapon_equip.connect(close_select_window)
	
func player_select_ability_slot(weapon:Weapon)->void:
	select_layout.visible = true
	

#logic is: closes if the player equips a new weapon
func close_select_window(weapon:Weapon, slot:int)->void:
	select_layout.visible = false
	
