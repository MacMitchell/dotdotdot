class_name Interactable extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group(Constants.INTERACTABLE_GROUP)


func interact(_interacter:Node)->void:
	print("INTERACT NOT IMPLEMENTED")

func try_to_interact(_interactor)->void:
	interact(_interactor)
