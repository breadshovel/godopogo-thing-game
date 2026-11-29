extends Node3D

var signals: Dictionary[StringName, Signal]

func signal_create(signalName: StringName, args: Array = []) -> Signal:
	add_user_signal(signalName, args)
	var newSignal := Signal(self, signalName)
	signals[signalName] = newSignal
	return newSignal

func signal_get_or_create(signalName: StringName, args: Array = []) -> Signal:
	if signals[signalName] != null:
		return signals[signalName]
		
	return signal_create(signalName, args)
