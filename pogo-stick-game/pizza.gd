extends Area3D

const DESPAWN_LENGTH := 20

#spawn in 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass#$DespawnTimer.start(DESPAWN_LENGTH) # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	if body.get_parent().name == "Player":
		var plr = body.get_parent()
		#plr.extra_health_managment(75)
		plr.pizza_amount += 3
		queue_free()

func _on_despawn_timer_timeout() -> void:
	queue_free()
