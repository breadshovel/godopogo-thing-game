extends Sprite2D

var backgrounds = {
	TITLESCREEN_BACKGROUND_1 = preload("res://Textures/title_sequence/titlescreen background 1.png"),
	TITLESCREEN_BACKGROUND_2 = preload("res://Textures/title_sequence/titlescreen background 3.png"),
	TITLESCREEN_BACKGROUND_3 = preload("res://Textures/title_sequence/titlescreen background 4.png"),
	TITLESCREEN_BACKGROUND_4 = preload("res://Textures/title_sequence/titlescreen background 5.png")
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func _on_titlefall_timer_timeout() -> void:
	while true:
		for i in backgrounds:
			texture = backgrounds[i]
			await get_tree().create_timer(0.923).timeout
			
