extends Area3D

@export var teleport_pos: Vector3
var player_damage_sound: AudioStream = preload("res://Sounds/hitHurt (1).wav")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node3D) -> void:
	if body.get_parent().name == "Player":
		body.global_position = teleport_pos
		body.health *= .7
		SoundSystem.play_audiostream(player_damage_sound, 0.0, 1.0)
