extends Node

var bought = false
var image = load("res://Textures/ammo_shop/shelf_images/dodgeeball.png")
var power_level = 1
var price = 400

func activate_purchase():
	GameState.dodgeball_obtained = true
	GameState.upgrade_gun("Dodgeball", 1)
	GameState.player_speed *= .75
	bought = true
	image = null

#++ +dodgeball,
#++ +1 shots amount
#++ +1 ammo rounds
#-- +10 weight (x.75 speed)
