# i hate the repetitive polling for input
# SO let's just put it all in one place and emit a signal :D
# written by zmopd (11/29/26)

extends Node

enum InputState {
	JustPressed,
	JustReleased,
	Pressed,
	Released
}

signal ACTION_TRIGGERED(action_name: StringName, inp_state: InputState, delta_time: float)
signal PHYSICS_PROCESS(delta_time: float)

var actions := InputMap.get_actions()

func _physics_process(delta: float) -> void:
	PHYSICS_PROCESS.emit(delta)

func _process(delta):
	for act in actions:
		if Input.is_action_just_pressed(act):
			ACTION_TRIGGERED.emit(act, InputState.JustPressed, delta)
		elif Input.is_action_pressed(act):
			ACTION_TRIGGERED.emit(act, InputState.Pressed, delta)
		elif Input.is_action_just_released(act):
			ACTION_TRIGGERED.emit(act, InputState.JustReleased, delta)
		else:
			ACTION_TRIGGERED.emit(act, InputState.Released, delta)
