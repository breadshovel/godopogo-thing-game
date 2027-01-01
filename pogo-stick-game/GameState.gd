extends Node

var wave := 1
var extra_health := false
var player_health = 100
var max_health = 100
var player_speed = 15
var shotgun_obtained := false
var dodgeball_obtained := false
var double_pizza_obtained := false

var egg_shells = 0
var pizza_amount = 3


var max_shots = {
	"Pistol": 10,
	"Shotgun": 0,
	"Dodgeball": 0	
}

var shots_amount = {
	"Pistol": 10,
	"Shotgun": 0,
	"Dodgeball": 0
}

var ammo_rounds = {
	"Pistol": 10,
	"Shotgun": 10,
	"Dodgeball": 1
}



var pizzaria_pizzas = 0
var ammo_crates = 0

var pizza_stats = {
	"heal_amount" = 75,
	"eat_time" = .5
}

func attribute_reset():
	wave = 1
	extra_health = false
	player_health = 100
	max_health = 100
	shotgun_obtained = false
	dodgeball_obtained = false
	double_pizza_obtained = false

	egg_shells = 0
	pizza_amount = 3
	
	max_shots = {
		"Pistol": 10,
		"Shotgun": 0,
		"Dodgeball": 0	
	}

	shots_amount = {
		"Pistol": 10,#10
		"Shotgun": 0,#2
		"Dodgeball": 0#1
	}

	ammo_rounds = {
		"Pistol": 10,#10
		"Shotgun": 10,#10
		"Dodgeball": 10#1
	}


	pizzaria_pizzas = 0
	ammo_crates = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_health(amount):
	player_health += amount
	max_health += amount

func upgrade_gun(gun, increase):
	max_shots[gun] += increase
	shots_amount[gun] = max_shots[gun]
	ammo_rounds[gun] += 1
	
func change_eat_time(amount):
	pizza_stats.eat_time += amount
	if pizza_stats.eat_time < 0: pizza_stats.eat_time = 0
