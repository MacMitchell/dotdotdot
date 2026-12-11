class_name WeaponBuffPickup extends Interactable

var _my_weapon_buff:WeaponBuff = null

func interact(_interacter:Node)->void:
	if _interacter.is_in_group(Constants.PLAYER_GROUP):
		_interacter.start_weapon_buff_pickup(_my_weapon_buff)
		queue_free();
		
func setup(weapon_buff:WeaponBuff)->void:
	_my_weapon_buff  = weapon_buff
