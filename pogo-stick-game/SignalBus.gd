extends Node3D

var signals: Dictionary[StringName, Signal]

signal pizzaria_entered
signal pizzaria_exited
signal announcer_signal
signal enemy_died
signal combo_started
signal combo_ended
signal shoot

var player_teleport_position

func signal_create(signalName: StringName, args: Array = []) -> Signal:
	add_user_signal(signalName, args)
	var newSignal := Signal(self, signalName)
	signals[signalName] = newSignal
	return newSignal

func signal_get_or_create(signalName: StringName, args: Array = []) -> Signal:
	if signals[signalName] != null:
		return signals[signalName]
		
	return signal_create(signalName, args)

func announce(message, time, position):
	announcer_signal.emit(message, time, position)
