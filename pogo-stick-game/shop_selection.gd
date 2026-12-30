extends TextureButton

@export var item: String
var item_object

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../..".shelves_ready.connect(stock)
	pressed.connect(on_pressed)
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func stock():
	if item: 
		item_object = $"../../Items".find_child(item)
		texture_normal = item_object.image

func on_pressed():
	if item_object != null:
		if GameState.egg_shells >= item_object.price:
			item_object.activate_purchase()
			texture_normal = null
			SoundSystem.play_audiostream(preload("res://Sounds/PurchaseNoises/pickupCoin.wav"), 0, 1)
			GameState.egg_shells -= item_object.price
		else:
			SoundSystem.play_audiostream(preload("res://Sounds/PurchaseNoises/cant buy.wav"), 0, 1)
		
func on_mouse_entered():
	if item_object != null: $"../../ToolTip".show_tool_tip(item_object.price)
	
func on_mouse_exited():
	$"../../ToolTip".hide_tool_tip()
