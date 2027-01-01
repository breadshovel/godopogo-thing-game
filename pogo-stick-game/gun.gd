class_name Gun extends Node3D

var reload_speed = 0
var bullet_amount = 0
var bullet_speed = 0
var scatter = 0
var bullet_despawn_ticks = 0
var recoil_amount = 0
var current_gun = ""
var shots_cap_amount
var shoot_sound: Resource
var shootsound_speed
var shootsound_start_time
var bullet_size
var damage
var bullet_disappear_on_impact

@onready var zapometer: MeterProgressBar = $"../../CanvasLayer/Meters/Zapometer"

const RELOAD_TIMER = preload("res://reload_timer.tscn")

var max_shots = {
	"Pistol": 10,
	"Shotgun": 2,
	"Dodgeball": 1	
}

var shots_amount = {
	"Pistol": 10,
	"Shotgun": 2,
	"Dodgeball": 1
}

var ammo_rounds = {
	"Pistol": 10,
	"Shotgun": 10,
	"Dodgeball": 3
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if GameState.shots_amount != null and GameState.ammo_rounds != null:
		shots_amount = GameState.shots_amount
		ammo_rounds = GameState.ammo_rounds
		
	# GET GUN STATS FROM GAMESTATE
	shots_amount = GameState.shots_amount
	ammo_rounds = GameState.ammo_rounds	
	max_shots = GameState.max_shots
		
	#set_gun("Shotgun") # Replace with function body.
	#print("SHOTS AMOUNT: " + str(shots_amount["Pistol"]))
	SignalBus.reload_completed.connect(finished_reloading)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	update_meters(delta)

func fire():
	if zapometer.value >= 100 and !has_node(current_gun):
		if shots_amount.get(current_gun) > 0:
			shoot()
			return true
		else:
			start_reload()
			return false
		
func set_gun(gun_name):
	
	if gun_name == "Pistol":
		shots_cap_amount = GameState.max_shots["Pistol"]
		reload_speed = 1
		bullet_amount = 1
		bullet_speed = 90
		scatter = 0
		bullet_despawn_ticks = 1
		recoil_amount = 0
		shoot_sound = preload("res://laserShoot.wav")
		shootsound_start_time = 0
		shootsound_speed = 2
		bullet_size = 1
		damage = 25
		bullet_disappear_on_impact = true

	if gun_name == "Shotgun":
		shots_cap_amount = GameState.max_shots["Shotgun"]
		reload_speed = 4
		bullet_amount = 45
		bullet_speed = 90
		scatter = .3
		bullet_despawn_ticks = .25
		recoil_amount = 50
		#shoot_sound = preload("res://Sounds/explosion (1).wav")
		shoot_sound = preload("res://Sounds/explosion (1).wav")
		shootsound_start_time = 0
		shootsound_speed = 1
		bullet_size = 1
		damage = 25
		bullet_disappear_on_impact = true
		
	if gun_name == "Dodgeball":
		shots_cap_amount = GameState.max_shots["Dodgeball"]
		reload_speed = 10
		bullet_amount = 1
		bullet_speed = 45
		scatter = 0
		bullet_despawn_ticks = 100
		recoil_amount = 0
		shoot_sound = preload("res://Sounds/explosion (1).wav")
		shootsound_start_time = 0
		shootsound_speed = 1
		bullet_size = 10
		damage = 150
		bullet_disappear_on_impact = false
		
	current_gun = gun_name

func has_shots_left():
	if shots_amount[current_gun] > 0:
		return true
	else:
		return false
		
func update_meters(deltaTime):
	if has_node(current_gun):
		var current_timer = get_node(current_gun)
		
		$"../Body".meters[MeterProgressBar.MeterType.Reload].update_reload(current_timer.time_left, reload_speed, deltaTime)
	else:
		$"../Body".meters[MeterProgressBar.MeterType.Reload].update_reload(0, 1, deltaTime)
	$"../Body".meters[MeterProgressBar.MeterType.Zap].update_progressive_zap(1000, deltaTime)
	
func shoot():
	SoundSystem.play_audiostream(shoot_sound, shootsound_start_time, shootsound_speed)
	SignalBus.shoot.emit($"../Body", bullet_speed, bullet_amount, scatter, bullet_despawn_ticks, bullet_size, damage, bullet_disappear_on_impact)
	shots_amount[current_gun] -= 1
	if shots_amount[current_gun] == 0:
		start_reload()

func start_reload():
	if ammo_rounds[current_gun] > 0:
		#$ReloadTimer.start(reload_speed)
		var new_timer = RELOAD_TIMER.instantiate()
		
		add_child(new_timer)
		new_timer.name = current_gun
		new_timer.shots_cap_amount = shots_cap_amount
		new_timer.start(reload_speed)
	
# on finished reloading	
func finished_reloading(timer_gun_name, local_shots_cap_amount) -> void:
	shots_amount[timer_gun_name] = local_shots_cap_amount
	ammo_rounds[timer_gun_name] -= 1
