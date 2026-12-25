extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/HealthBoost.png")

func activate_purchase():
	GameState.extra_health = true
	#play chaching sound WILL ADD LATER
	bought = true
	image = null
	GameState.player_health = 200
