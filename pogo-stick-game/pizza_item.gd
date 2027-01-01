extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/double pizza.png")
var power_level = 1
var price = 100

func activate_purchase():
	#GameState.double_pizza_obtained = true
	GameState.pizza_amount += 3
	#GameState.player_health -= 50
	bought = true
	image = null

#++ +3 pizza
