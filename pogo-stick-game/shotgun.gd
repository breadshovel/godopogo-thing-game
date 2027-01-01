extends Node

var bought = false
var image = load("res://Textures/shotgun_store.png")
var power_level = 1
var price = 200

func activate_purchase():
	GameState.shotgun_obtained = true
	GameState.upgrade_gun("Shotgun", 2)
	GameState.player_speed *= .75
	bought = true
	image = null

#++ +shotgun,
#++ +2 shots amount
#++ +1 ammo rounds
#-- +10 weight (x.75 speed)
