class_name MeterProgressBar extends TextureProgressBar

@export var PROGRESS_BAR_EMPTY_GOLD = preload("res://Textures/progress bar empty GOLD.png")
@export var PROGRESS_BAR_EMPTY = preload("res://progress bar empty.png")

enum MeterType {
	Health,
	Charge,
	Zap,
	Reload
}

const CHARGE_INCREASE: float = 40
const CHARGE_DECREASE: float = 40

@export var Type: MeterType

var value_float: float = 0

func start() -> void:
	if Type == MeterType.Charge:
		value_float = 100
		print("hi")
	else:
		print("idiot")



# class methods
func update_bar(newValue: float):
	value = newValue
	value_float = newValue

func update_progressive_zap(increase, deltaTime: float):
	value_float += increase*deltaTime;
	value = ceil(value_float)

func update_progressive_charge(increase: bool, deltaTime: float):
	if !$"../../../Player/Body".in_building:
		if (increase):
			value_float += CHARGE_INCREASE * deltaTime
		else:
			value_float = maxf(0.0, value_float - CHARGE_DECREASE*deltaTime)
			
		value = round(value_float)
	else:
		value = 100
	
func update_reload(time_left, reload_time, deltaTime: float):
	value_float = (time_left / reload_time) * 100
	value = ceil(value_float)
