class_name Player extends Entity

@onready var hit_box: Area2D = $HitBox


const JAB = preload("res://scenes/weapon/jab/jab.tscn")
const SLASH = preload("res://scenes/weapon/slash/slash.tscn")
const SIMPLE_SHOOT = preload("res://scenes/weapon/simple_shoot/simple_shoot.tscn")
const BIG_MISSLE = preload("uid://cmc5hntvnrv1k")
const TELEPORT = preload("uid://q1p78vyw5uxg")
const TELEPORT_ATTACK = preload("uid://bvhjkkiu2dclv")
const WEAPON_BUFF = preload("uid://bpc0gvu72ib3a")

const SPEED = 300.0

var _level = null


func get_input_direction()->Vector2:
	var y = Input.get_axis("up","down")
	var x = Input.get_axis("left","right")
	return Vector2(x,y).normalized()


func get_target_position()->Vector2:
	return get_global_mouse_position()

func get_attack_rotation()->float:
	return (get_global_mouse_position() - global_position).angle()

func _ready() -> void:
	super._ready()
	add_to_group(Constants.PLAYER_GROUP)
	add_to_group(Constants.TARGETABLE_FRIENDS)
	set_weapons()
	weapon_holder.teleport.connect(teleport)
	weapon_holder.weapon_change.connect(weapon_change)
	#WATCH OUT
	_level = get_parent()

func set_weapons()->void:
	var main_weapon = JAB.instantiate()
	equip_weapon(main_weapon)
	
	var test_shoot = SIMPLE_SHOOT.instantiate()
	equip_weapon(test_shoot,0)
	
	var test_spray = BIG_MISSLE.instantiate()
	equip_weapon(test_spray,1)
	
	var test_teleport = TELEPORT_ATTACK.instantiate()
	equip_weapon(test_teleport,2)

func take_damage(damage:float)->void:
	super.take_damage(damage)
	Signalub.emit_player_health_change(_health,max_health)

#used in the interactable for weapon pickup
func weapon_change(new_weapon:Weapon, old_weapon:Weapon, slot:int)->void:
	Signalub.emit_player_weapon_equip(new_weapon,slot)

#avoid using for dropped weapons. Use when forcing sucj as when game starts
func equip_weapon(weapon,slot =-1)->void:
	if(slot == -1):
		weapon_holder.set_main_weapon(weapon)
	else:
		weapon_holder.set_ability_slot(weapon,slot)
	weapon_change(weapon, null, slot)
		
func _physics_process(delta: float) -> void:	
	var input_direction = get_input_direction()
	velocity = input_direction * speed	
	velocity += get_force_vector(delta)
	move_and_slide()

func dash()->void:
	var dash_force  = Force.new()
	dash_force.setup(2000,get_input_direction().angle(),10000,self)
	add_force(dash_force)

func teleport(pos:Vector2)->void:
	global_position= _level.get_closest_cord_in_map(pos)

func start_weapon_pickup(weapon_to_add:Weapon)->void:
	Signalub.emit_player_select_ability_slot(weapon_to_add)
	weapon_holder.enable_weapon_pickup(weapon_to_add)

func start_weapon_buff_pickup(buff_to_add:WeaponBuff)->void:
	weapon_holder.add_weapon_buff(buff_to_add)


func interact()->void:
	var overlap = hit_box.get_overlapping_areas()
	var foundIndex = overlap.find_custom(EntityUtils.find_interactable)
	if foundIndex >= 0:
		var found_interact:Interactable = overlap[foundIndex]
		found_interact.try_to_interact(self)


func handle_ability_input(slot:int)->void:
	weapon_holder.activate_ability_slot(get_target_position(),slot)

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("dash"):
		dash()
	if Input.is_action_just_pressed("main_attack"):
		handle_ability_input(Constants.ABILITY_SLOT_MAIN)
	if Input.is_action_just_pressed("Ability_1"):
		handle_ability_input(Constants.ABILITY_SLOT_0)
	if Input.is_action_just_pressed("Ability_2"):
		handle_ability_input(Constants.ABILITY_SLOT_1)
	if Input.is_action_just_pressed("Ability_3"):
		handle_ability_input(Constants.ABILITY_SLOT_2)
	if Input.is_action_just_pressed("interact"):
		interact()
	if Input.is_action_just_pressed("test"):
		#Signalub.emit_spawn_weapon_pickup(JAB.instantiate(),Vector2.ZERO)
		
		#var test_buff:WeaponBuff = WEAPON_BUFF.instantiate()
		#test_buff._damage_mult = 100
		#Signalub.emit_spawn_weapon_buff_pickup(test_buff, global_position)
		
		Signalub.emit_request_artifact_spawn(global_position)
		
		#weapon_holder.add_follower()
	
