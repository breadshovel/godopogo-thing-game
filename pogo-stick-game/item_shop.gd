extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

signal shelves_ready

var item_shelves = [
	$Buttons/ShopSelection1,
	$Buttons/ShopSelection2,
	$Buttons/ShopSelection3,
	$Buttons/ShopSelection4,
	$Buttons/ShopSelection5,
	$Buttons/ShopSelection6
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	item_shelves.shuffle()
	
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
	$Buttons/ShopSelection3.item = "HealthBoost"
