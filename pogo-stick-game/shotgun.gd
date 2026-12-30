extends Node

var bought = false
var image = load("res://Textures/shotgun_store.png")
var power_level = 1
var price = 200

func activate_purchase():
	GameState.shotgun_obtained = true
	bought = true
	image = null
