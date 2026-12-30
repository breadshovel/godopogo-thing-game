extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/dodgeeball.png")
var power_level = 1
var price = 400

func activate_purchase():
	GameState.dodgeball_obtained = true
	bought = true
	image = null
