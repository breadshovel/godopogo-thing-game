extends Timer

@export var for_which_gun: String

var shots_cap_amount

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timeout() -> void:
	SignalBus.reload_complete(name, shots_cap_amount)
	queue_free() # Replace with function body.
