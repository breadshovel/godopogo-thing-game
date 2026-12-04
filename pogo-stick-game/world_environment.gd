extends WorldEnvironment


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.pizzaria_entered.connect(enable_fog)
	SignalBus.pizzaria_exited.connect(disable_fog)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func enable_fog():
	if $"../buildings".yellow:
		environment.fog_light_color = Color("#a58750")
	else:
		environment.fog_light_color = Color("#3c4aa2")
		
	environment.fog_light_energy = 1
	environment.fog_density = .01
	environment.fog_enabled = true

func disable_fog():
	environment.fog_enabled = true
	environment.fog_light_color = Color("#dd5f4d")
	environment.fog_light_energy = .7
	environment.fog_density = .002
