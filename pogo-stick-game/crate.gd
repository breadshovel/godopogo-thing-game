extends Area3D

const DESPAWN_LENGTH := 20

#spawn in 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameState.pizzaria_pizzas += 3
	GameState.ammo_crates += 5
	#pass#$DespawnTimer.start(DESPAWN_LENGTH) # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	if body.get_parent().name == "Player":
		var plr = body.get_parent()
		var gun = plr.get_node("Gun")
		
		for i in gun.ammo_rounds:
			gun.ammo_rounds[i] += GameState.ammo_crates
			GameState.ammo_crates = 0
		#plr.extra_health_managment(75)
		queue_free()

func _on_despawn_timer_timeout() -> void:
	queue_free()
