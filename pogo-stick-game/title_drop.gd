extends Sprite2D

var fall = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if fall:
		position.y += 800 * delta


func _on_titlefall_timer_timeout() -> void:
	$"../titlefall timer".stop()
	#fall = true
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.tween_property(self, "position", Vector2(432, 113), 0.23075)
	print("HI")
	
	await tween.finished
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_loops()
	
	tween.tween_property(self, "position", Vector2(432, 116), 1.8460)
	tween.tween_property(self, "position", Vector2(432, 110), 1.8460)
	
	var tween2 = create_tween()
	tween2.set_trans(Tween.TRANS_SINE)
	tween2.set_loops()
	
	tween2.tween_property(self, "rotation", deg_to_rad(-2), 3)
	tween2.tween_property(self, "rotation", deg_to_rad(2), 3)
