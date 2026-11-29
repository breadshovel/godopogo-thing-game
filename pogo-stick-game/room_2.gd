extends StaticBody3D

@export var OBJECT: Resource

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.pizzaria_entered.connect(initiate_room)

func initiate_room():
	var object = OBJECT.instantiate()
	add_child(object)
	object.position = Vector3(18.651, 7.177, 48.098)
	object.rotation = Vector3(0, 60, 0)
	$"Platform 1".position.z = randf_range(47, 53)
	$"Platform 2".position.z = randf_range(47, 53)
