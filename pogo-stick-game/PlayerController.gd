class_name PlayerController extends CharacterBody3D
# centralized place for controlling the player's movement and ui
# written by: zmopd 11/18/26
const GROUND_POUND_SOUND = preload("res://Sounds/hitHurt (2).wav")

class Constants:
	static var ON_HJUMP_ENTERED: Signal = SignalBus.signal_create("on_jump_entered", [
		{ "name": "controller", "type": TYPE_OBJECT }
	])
	static var ON_HJUMPED: Signal = SignalBus.signal_create("on_jumped", [
		{ "name": "controller", "type": TYPE_OBJECT },
		{ "name": "velocity", "type": TYPE_FLOAT }
	])
	static var ON_HJUMP_ENDED: Signal = SignalBus.signal_create("on_jump_ended", [
		{ "name": "controller", "type": TYPE_OBJECT }
	])
	
	#sound
	static var TROMBOING: AudioStream = preload("res://Sounds/07 Tromboing.mp3")
	static var THUNK: AudioStream = preload("res://Sounds/83 Thunk.mp3")
	
	# velocity
	static var SPEED: float = 15.0
	static var HIGH_JUMP_VELOCITY: float = 15.0
	static var REGULAR_JUMP_VELOCITY: float = 4.5
	# input
	static var CENTER_MOUSE: StringName = "center_mouse"
	static var GROUND_POUND: StringName = "ground_pound"
	static var MOUSE_SENSITIVITY: float = 0.001
	static var CHARGE_HOLD_THRESHOLD: float = 0.0
	
	#pictures
	
	
var health: int
var collision_shape: CollisionShape3D

var meters: Dictionary[MeterProgressBar.MeterType, MeterProgressBar]

const BITE = preload("res://Sounds/Bite.wav")

var ms_captured: bool
var ground_pound: bool
var on_high_jump: bool
var ready_to_jump: bool
var already_on_ground: bool
var finished_eating := false
var eating := false

var charge: float
var jump_velocity: float
var extra_health_bar
var extra_health: float
var recoil_direction: Vector3 = Vector3.ZERO
var recoil_friction
var direction
var move_vel: Vector3 = Vector3.ZERO
var recoil_amount

var in_building := false

var pizza_stats = {
	"heal_amount" = 75,
	"eat_time" = .5
}

signal hit_ground
signal pizza_timer_start
signal pizza_timer_cancel

@onready var plr = $".."

func init(hitpoints: int, cs3D: CollisionShape3D):
	self.health = GameState.player_health
	self.collision_shape = cs3D
	
	self.already_on_ground = is_on_floor()
	self.ms_captured = true
	self.ground_pound = false
	self.on_high_jump = false
	self.ready_to_jump = false
	
	self.charge = 0
	self.jump_velocity = Constants.REGULAR_JUMP_VELOCITY
	
	# dependency injection (kind of)
	for node in get_tree().get_nodes_in_group("PlayerMeters"):
		if node is MeterProgressBar:
			meters[node.Type] = node

func high_jump():
	velocity.y = jump_velocity
	already_on_ground = false
	Constants.ON_HJUMPED.emit(self)

var space_hold: float = 0.0

func _ready() -> void:
	SignalBus.pizzaria_entered.connect(declare_in_building)
	SignalBus.pizzaria_exited.connect(declare_out_building)	

func input_update(deltaTime: float):
	meters[MeterProgressBar.MeterType.Health].update_bar(health)

	extra_health_bar = $"../../CanvasLayer/Meters/PlayerExtraHealthBar"
	
	if health > 100:
		extra_health = health - 100
		
		extra_health_bar.visible = true
		extra_health_bar.update_bar(extra_health)
	else:
		extra_health_bar.visible = false
		
	if space_hold >= Constants.CHARGE_HOLD_THRESHOLD && Input.is_action_pressed("ui_accept"):
		meters[MeterProgressBar.MeterType.Charge].update_progressive_charge(true, deltaTime)
		space_hold = 0
	elif Input.is_action_just_pressed("ui_accept"):
		space_hold += deltaTime
	else:
		space_hold = 0
		meters[MeterProgressBar.MeterType.Charge].update_progressive_charge(true, deltaTime)
	
	#jump higher if jump is pressed and chargeometer is full
	if Input.is_action_pressed("ui_accept") and (meters[MeterProgressBar.MeterType.Charge].value == 100 or in_building == true):
		jump_velocity = Constants.HIGH_JUMP_VELOCITY
		ready_to_jump = true
		Constants.ON_HJUMP_ENTERED.emit(self)
	
	if is_on_floor() && !already_on_ground:
		$"../Camera3D".set_cam_y(position.y)
		already_on_ground = true
		Constants.ON_HJUMP_ENDED.emit(self)
	
	#R toggles mouse capture
	if Input.is_action_just_pressed(Constants.CENTER_MOUSE):
		ms_captured = !ms_captured
		
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if (ms_captured) else Input.MOUSE_MODE_VISIBLE
		
	if Input.is_action_just_pressed(Constants.GROUND_POUND) && on_high_jump and !in_building:
		ground_pound = true
		on_high_jump = false
		SoundSystem.play_audiostream(Constants.THUNK, 0.28)
		
	if Input.is_action_just_pressed("shoot"):# and $"../..".game_start:
		var gun_fired = $"../Gun".fire()
		
		if gun_fired:
			recoil_amount = $"../Gun".recoil_amount
			recoil_direction = -(transform.basis * Vector3(0, 0, -1)).normalized()
			recoil_friction = 1

#func _unhandled_input(event: InputEvent) -> void:
	#if (event is InputEventMouseMotion):
		#rotate_y(-event.screen_relative.x * Constants.MOUSE_SENSITIVITY)
		#var camera_pivot = $CameraPivot
#
		## Rotate camera up and down
		#camera_pivot.rotate_x(-event.screen_relative.y * Constants.MOUSE_SENSITIVITY)
#
		## Prevent camera from flipping upside down
		#camera_pivot.rotation.x = clamp(
			#camera_pivot.rotation.x,
				#deg_to_rad(-89),
				#deg_to_rad(10)
		#)

func physics_control(delta: float):	
	#--------------------------DEATH LOGIC----------------------------
	if position.y <= 0:
		health = 0
		
	#------------------IF RIGHT CLICK USE A PIZZA I GUESS-------------
	pizza_logic()
	
	
	
	#------------------------MOVEMENT LOGIC----------------------------
	
	#if theres a ground pound, override all phyisics
	if !ground_pound:
		#make sure scale is right
		#$CollisionShape3D.scale = Vector3(1, 1, 1)
		
		# Add the gravity.ss
		if !is_on_floor():
			velocity += get_gravity() * delta
			
		# Handle jump.
		#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#	velocity.y = JUMP_VELOCITY
		if is_on_floor() && (!Input.is_action_pressed("ui_accept") || !ready_to_jump):
			if jump_velocity == Constants.HIGH_JUMP_VELOCITY:
				high_jump()
			else:
				velocity.y = jump_velocity
			
			on_high_jump = false
			#if max jump, then reset chargeometer
			if ready_to_jump:
				meters[MeterProgressBar.MeterType.Charge].update_bar(0)
				SoundSystem.play_audiostream(Constants.TROMBOING, 0, randf_range(0.75, 2))
				on_high_jump = true
		
		
		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay acations.
		# ^ why haven't you changed this? (from zmopd)
		var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		move_vel = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if move_vel && !(Input.is_action_pressed("ui_accept") && is_on_floor() && ready_to_jump):
			move_vel.x = move_vel.x * Constants.SPEED
			move_vel.z = move_vel.z * Constants.SPEED
		else:
			move_vel.x = move_toward(move_vel.x, 0, Constants.SPEED)
			move_vel.z = move_toward(move_vel.z, 0, Constants.SPEED)
		
		# if on floor and jump cooldown is on, sets jump cooldown to false and resets jump tihng
		if is_on_floor():
			$"../Camera3D".set_cam_y(position.y)
			if not Input.is_action_pressed("ui_accept"):
				jump_velocity = Constants.REGULAR_JUMP_VELOCITY
				ready_to_jump = false
				
		if recoil_direction:
			velocity.x = (recoil_direction.x * recoil_amount * recoil_friction) + move_vel.x
			velocity.z = (recoil_direction.z * recoil_amount * recoil_friction) + move_vel.z
		else:
			velocity.x = move_vel.x
			velocity.z = move_vel.z
			
		#friction calculation	
		if recoil_friction:
			if on_high_jump:
				recoil_friction /= exp(3 * delta)
			else:
				recoil_friction /= exp(10 * delta)
				
		move_and_slide()
	
	else:
		position.y -= 20 * delta
		
		if position.y <= 1.5:
			ground_pound = false
			#collision_shape.scale = Vector3(1, 1, 1)


func _on_groundpoundcollision_body_entered(body: Node3D) -> void:
	if ground_pound and body.get_parent().name == "enemies":
		#print(body.name)
		body.knockback()
		SoundSystem.play_audiostream(GROUND_POUND_SOUND, 0, 1)
		
func pizza_logic():
	var timer = $"../PizzaTimer"
	
	if Input.is_action_just_pressed("heal") and GameState.pizza_amount > 0:
		if pizza_stats.eat_time == 0:
			pizza_eat()
		else:
			eating = true
			pizza_timer_start.emit(pizza_stats.eat_time)
			Constants.SPEED /= 4
		
	if (Input.is_action_just_released("heal") and eating) or finished_eating:
		pizza_timer_cancel.emit()
		Constants.SPEED *= 4
		finished_eating = false
		eating = false

func _on_pizza_timer_timeout() -> void:
	pizza_eat()
	
	finished_eating = true
	eating = false
	pizza_timer_cancel.emit()

##extremely stupid way of fixing it
#func _ready() -> void:
	#ground_pound = true
	#on_high_jump = true
	#ground_pound = false
	#on_high_jump = false
	#ground_pound = true
	#on_high_jump = true
	#ground_pound = false
	#on_high_jump = false
	#

func declare_in_building():
	in_building = true
	$"../../CanvasLayer/Meters/Chargeometer".texture_over = $"../../CanvasLayer/Meters/Chargeometer".PROGRESS_BAR_EMPTY_GOLD
	
func declare_out_building():
	in_building = false
	$"../../CanvasLayer/Meters/Chargeometer".texture_over = $"../../CanvasLayer/Meters/Chargeometer".PROGRESS_BAR_EMPTY
	
func pizza_eat():
	plr.extra_health_managment(pizza_stats.heal_amount)
	GameState.pizza_amount -= 1
	SoundSystem.play_audiostream(BITE, 0, 1)
