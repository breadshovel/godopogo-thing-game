extends Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_pizza_timer() # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"../..".game_start and $".".is_paused():
		$".".set_paused(false)
	
	if !$"../..".game_start:
		$".".set_paused(true)
		
func start_pizza_timer():
	start(randf_range(20, 30))
