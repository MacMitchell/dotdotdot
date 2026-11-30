class_name AbilityIcon extends Control


@onready var cool_down_bar: TextureProgressBar = $CoolDownBar


@export var my_slot = -2;

var _my_weapon:Weapon = null
func _enter_tree() -> void:
	Signalub.player_weapon_equip.connect(weapon_equip)
# Called when the node enters the scene tree for the first time.

func _process(delta: float) -> void:
	if _my_weapon == null or !is_instance_valid(_my_weapon):
		no_weapon_display()
		return
	cool_down_bar.value = (_my_weapon.get_cooldown_left()/ _my_weapon.get_total_cooldown()) * 100
	

func no_weapon_display()->void:
	cool_down_bar.value=100



func weapon_equip(weapon:Weapon, slot:int)->void:
	if slot != my_slot:
		return
	_my_weapon = weapon
	
