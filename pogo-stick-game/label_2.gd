extends Label

var sound = preload("res://Sounds/laserShoot.wav")

var time_left_decimal
@onready var timer = $"../../InGameTimer"


# Called when the node enters the scene tree for the first time.
func _process(delta: float) -> void:
	text = str(snapped(timer.time_left, 1))
	
	time_left_decimal = timer.time_left - int(timer.time_left) 
	
	if timer.time_left < (10 * timer.slow_down_scale) and time_left_decimal >= (.9 * timer.slow_down_scale): 
		visible = true 
		SoundSystem.play_audiostream(sound, 0, 3)
	else: 
		visible = false
