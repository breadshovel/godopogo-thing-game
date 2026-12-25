extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.game_start.connect(play_check)
	SignalBus.pizzaria_entered.connect(up_volume)
	SignalBus.pizzaria_exited.connect(down_volume)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_check():
	if GameState.wave == 1:
		play()
		volume_db = -80

func down_volume():#func _on_enemies_all_enemies_dead() -> void:
	print("building exited")
	volume_db = -80

func up_volume():
	volume_db = 0
	print("building entered")
	
func _on_player_player_died() -> void:
	volume_db = -80
