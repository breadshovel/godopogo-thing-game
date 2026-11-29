extends MeshInstance3D

func _ready() -> void:
	visible = false
	PlayerController.Constants.ON_HJUMP_ENTERED.connect(func(_a): visible = true)
	PlayerController.Constants.ON_HJUMPED.connect(func(_a): visible = false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(_delta: float) -> void:
#	position.y = (player.global_position.y * -1) + .5
