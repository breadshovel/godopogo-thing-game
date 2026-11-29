extends Sprite2D

@export var ITEM_HOTBAR_NOT_HELD: Resource
@export var ITEM_HOTBAR_HELD: Resource

@export var hotbar_item: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"../../../Player/Body".current_hotbar_item == hotbar_item:
		texture = ITEM_HOTBAR_HELD
	else:
		texture = ITEM_HOTBAR_NOT_HELD
