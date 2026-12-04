extends Sprite2D

const TUTORIAL_SCREEN_1 = preload("res://Textures/tutorial screen 1.png")
const TUTORIAL_SCREEN_2 = preload("res://Textures/tutorial screen 2.png")

var step = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		step += 1
		
	if step == 1:
		texture = TUTORIAL_SCREEN_1
	elif step == 2:
		texture = TUTORIAL_SCREEN_2
	elif step == 3:
		get_tree().change_scene_to_file("res://node_3d.tscn") # changes to main game when pressed
