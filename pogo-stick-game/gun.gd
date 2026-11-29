extends Node3D

var reload_speed = 0
var bullet_amount = 0
var bullet_speed = 0
var scatter = 0
var bullet_despawn_ticks = 0
var recoil_amount = 0
var current_gun = ""
var shots_cap_amount

@onready var zapometer: MeterProgressBar = $"../../CanvasLayer/Meters/Zapometer"

var shots_amount = {
	"Pistol": 10,
	"Shotgun": 2
}

var ammo_rounds = {
	"Pistol": 10,
	"Shotgun": 10
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#set_gun("Shotgun") # Replace with function body.
	print("SHOTS AMOUNT: " + str(shots_amount["Pistol"]))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_meters(delta)

func fire():
	if zapometer.value >= 100 and $ReloadTimer.is_stopped():
		if shots_amount[current_gun] > 0:
			shoot()
			return true
		else:
			start_reload()
			return false
		
func set_gun(gun_name):
	
	if gun_name == "Pistol":
		shots_cap_amount = 10
		reload_speed = 1
		bullet_amount = 1
		bullet_speed = 45
		scatter = 0
		bullet_despawn_ticks = 1
		recoil_amount = 0

	if gun_name == "Shotgun":
		shots_cap_amount = 2
		reload_speed = 4
		bullet_amount = 45
		bullet_speed = 90
		scatter = .3
		bullet_despawn_ticks = .25
		recoil_amount = 50
	
	current_gun = gun_name

func has_shots_left():
	if shots_amount[current_gun] > 0:
		return true
	else:
		return false
		
func update_meters(deltaTime):
	$"../Body".meters[MeterProgressBar.MeterType.Reload].update_reload($ReloadTimer.time_left, reload_speed, deltaTime)
	$"../Body".meters[MeterProgressBar.MeterType.Zap].update_progressive_zap(500, deltaTime)
	
func shoot():
	SignalBus.shoot.emit($"../Body", bullet_speed, bullet_amount, scatter, bullet_despawn_ticks)
	shots_amount[current_gun] -= 1

func start_reload():
	if ammo_rounds[current_gun] > 0:
		$ReloadTimer.start(reload_speed)
	
# on finished reloading	
func _on_reload_timer_timeout() -> void:
	$ReloadTimer.stop()
	shots_amount[current_gun] = shots_cap_amount
	ammo_rounds[current_gun] -= 1
