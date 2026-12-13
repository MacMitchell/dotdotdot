class_name Entity extends CharacterBody2D

@onready var weapon_holder: WeaponHolder = $WeaponHolder

@export var max_health:float = 100;
@export var speed:float = 1000

var _health:float
var _forces:Array[Force]  = []

signal destoryed

# FORCE FUNCTION
func add_force(new_force:Force)->void:
	_forces.append(new_force)


func remove_force(remove_me:Force)->void:
	_forces.erase(remove_me)
	
func get_force_vector(delta:float)->Vector2:
	var return_vector = Vector2.ZERO
	for single_force:Force in _forces:
		return_vector += single_force.apply_force(delta)
	return return_vector
	
func _ready() -> void:
	_health = max_health
	EntityUtils.add_to_entity_basics_group(self)

	
func get_level()->Level:
	return get_tree().get_nodes_in_group(Constants.LEVEL_GROUP)[0]

func get_random_base()->Base:
	return get_tree().get_nodes_in_group(Constants.BASE_GROUP).pick_random()


func destory()->void:
	destoryed.emit()
	queue_free()

func die()->void:
	destory()

func take_damage(damage:float)->void:
	_health -= damage
	if _health <= 0:
			die()

func _on_hit_box_area_entered(area: Area2D) -> void:
	if area.is_in_group(Constants.HURT_BOX_GROUP):
		take_damage(area.get_damage(self))
		#_health -= area.get_damage(self)
		#if _health <= 0:
		#	die()
