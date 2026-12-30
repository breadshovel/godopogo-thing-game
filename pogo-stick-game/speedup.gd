extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/speedup.png")
var power_level = 1
var price = 200

func activate_purchase():
	GameState.speed_up_obtained = true
	bought = true
	image = null
