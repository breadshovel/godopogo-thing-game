extends Node3D

signal pizzaria_entered
signal pizzaria_exited
signal announcer_signal
signal enemy_died
signal combo_started
signal combo_ended
signal shoot
signal reload_completed

var player_teleport_position

func announce(message, time, position):
	announcer_signal.emit(message, time, position)

func reload_complete(gun_name, shots_cap_amount):
	reload_completed.emit(gun_name, shots_cap_amount)
