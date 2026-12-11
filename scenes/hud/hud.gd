extends Control

@onready var select_layout: HBoxContainer = $"MainMargin/Ability Margin/VBoxContainer/SelectLayout"
@onready var health_bar: TextureProgressBar = $"MainMargin/Ability Margin/VBoxContainer/HealthBar"

func _ready() -> void:
	Signalub.player_select_ability_slot.connect(player_select_ability_slot)
	Signalub.player_weapon_equip.connect(close_select_window)
	Signalub.player_health_change.connect(player_health_change)
	
func player_select_ability_slot(weapon:Weapon)->void:
	select_layout.visible = true
	

#logic is: closes if the player equips a new weapon
func close_select_window(weapon:Weapon, slot:int)->void:
	select_layout.visible = false
	

func player_health_change(updated_health:float, max_health:float)->void:
	health_bar.value = (updated_health/max_health) * 100
