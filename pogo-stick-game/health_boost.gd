extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/HealthBoost2.png")
var power_level = 1
var price = 100

func activate_purchase():
	GameState.extra_health = true
	#GameState.shotgun_obtained = true
	#play chaching sound WILL ADD LATER
	bought = true
	image = null
	GameState.player_health = 200
