extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/HealthBoost2.png")
var power_level = 1
var price = 100

func activate_purchase():
	GameState.pizza_stats.eat_time += 0.5
	#GameState.shotgun_obtained = true
	#play chaching sound WILL ADD LATER
	bought = true
	image = null
	GameState.add_health(100)

	
	
#++ +100 health
#-- +0.5 eating time
