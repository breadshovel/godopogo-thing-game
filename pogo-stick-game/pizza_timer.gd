extends Timer

const PROGRESS_BAR = preload("res://progress_bar.tscn")

var reload_bar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../Body".pizza_timer_start.connect(on_pizza_timer_start)
	$"../Body".pizza_timer_cancel.connect(on_pizza_timer_cancel)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if reload_bar != null:
		reload_bar.value = int(time_left * (100/wait_time))
		#print(reload_bar.value)

func on_pizza_timer_start(time):
	start(time)
	##INSTANTIATE EATING BAR
	reload_bar = PROGRESS_BAR.instantiate() 
	add_child(reload_bar)
	reload_bar.position.x = 383
	reload_bar.position.y = 300
	reload_bar.texture_progress = preload("res://eating bar.png")

func on_pizza_timer_cancel():
	stop()
	if reload_bar != null:
		reload_bar.queue_free()
		reload_bar = null
