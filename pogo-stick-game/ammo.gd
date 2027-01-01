extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/ammo_itemshop.png")
var power_level = 1
var price = 100

func activate_purchase():
	#GameState.double_pizza_obtained = true
	for i in GameState.ammo_rounds:
			GameState.ammo_rounds[i] += 5
	#GameState.player_health -= 50
	bought = true
	image = null

#++ +5 ammo
