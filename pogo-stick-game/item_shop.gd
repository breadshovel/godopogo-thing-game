extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

signal shelves_ready

@onready var item_shelves = [
	$Buttons/ShopSelection1,
	$Buttons/ShopSelection2,
	$Buttons/ShopSelection3,
	$Buttons/ShopSelection4,
	$Buttons/ShopSelection5,
	$Buttons/ShopSelection6
]

var items_1 = [
	"HealthBoost",
	"Shotgun",
	"Dodgeball",
	"Speedup",
	"QuickEat",
	"Pizza",
	"Ammo"
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	item_shelves.shuffle()
	items_1.shuffle()
	
	animated_sprite_2d.play("smile")
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	stock_shelves()
	shelves_ready.emit()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://node_3d.tscn")

func stock_shelves():
	for i in range(item_shelves.size()):
		if i <= items_1.size() - 1:
			item_shelves[i].item = items_1[i]
#	item_shelves[1].item = "HealthBoost"
#	$Buttons/ShopSelection6.item = "HealthBoost"
