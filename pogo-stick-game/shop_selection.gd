extends TextureButton

@export var item: String
var item_object

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../..".shelves_ready.connect(stock)
	pressed.connect(on_pressed)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func stock():
	if item: 
		item_object = $"../../Items".find_child(item)
		texture_normal = item_object.image

func on_pressed():
	item_object.activate_purchase()
	texture_normal = null
	SoundSystem.play_audiostream(preload("res://Sounds/PurchaseNoises/pickupCoin.wav"), 0, 1)
	
