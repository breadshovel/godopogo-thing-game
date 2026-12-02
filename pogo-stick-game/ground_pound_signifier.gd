extends Sprite2D

@onready var playerbody = $"../../Player/Body"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	visible = playerbody.on_high_jump and !playerbody.ground_pound and playerbody.velocity.y < 0 and !playerbody.in_building
		
