class_name Player extends Node3D

var controller: PlayerController
var body_gloposition: Vector3:
	get:
		return controller.global_position

#literally just set starting point
func _ready() -> void:
	controller = $Body
	controller.init(100, $Body/Area3D/CollisionShape3D)

func _process(delta: float) -> void:
	if $"..".game_start:
		if (controller.health <= 0):
			SoundSystem.check_death_sequence(self, $"../CanvasLayer/DeathScreen", delta)
			return
			
		controller.input_update(delta)

func _physics_process(delta: float) -> void:
	if $"..".game_start:
		controller.physics_control(delta)

func ground_pound() -> bool:
	return controller.ground_pound
	
func take_damage(damage: float):
	controller.health -= damage
