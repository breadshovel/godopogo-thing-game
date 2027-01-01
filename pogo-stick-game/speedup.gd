extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/speedup.png")
var power_level = 1
var price = 200

func activate_purchase():
	GameState.player_speed += 5
	GameState.max_health *= .75
	GameState.player_health = GameState.max_health
	bought = true
	image = null

#++ +5 speed
#-- -25 health OR x.75 health
