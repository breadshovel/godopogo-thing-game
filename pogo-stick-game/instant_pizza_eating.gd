extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/pizza quick eat.png")
var power_level = 1
var price = 200

func activate_purchase():
	#GameState.double_pizza_obtained = true
	GameState.change_eat_time(-.75)
	GameState.max_health -= 50
	GameState.player_health = GameState.max_health
	bought = true
	image = null

#++ -0.75 eating time
#-- -50 health
