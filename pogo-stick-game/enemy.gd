extends CharacterBody3D

var damage_sound: AudioStream = preload("res://Sounds/hitHurt.wav")
var death_sound: AudioStream = preload("res://universfield-dramatic-death-collapse-352720.mp3")
var player_damage_sound: AudioStream = preload("res://Sounds/hitHurt (1).wav")

var SPEED = randf_range(4.5, 23)#5.0
var speed_backup = SPEED
var speed_backup2 = SPEED
const JUMP_VELOCITY = 7
var jump = false
var movement_decision: Vector2
var health = 100
var old_speed: float
var sound_cooldown_go_back_to = randf_range(.2,.3)
var sound_cooldown: float = sound_cooldown_go_back_to

func _ready() -> void:
	if SPEED >= 15:
		var material = $MeshInstance3D.get_active_material(0)
#		if material:
		material.albedo_color = Color.RED
	
	if $"../../Player/Body":
		if $"../../Player/Body".in_building:
			stay_still()
	
	SignalBus.pizzaria_entered.connect(stay_still)
	SignalBus.pizzaria_exited.connect(allow_movement)

func _physics_process(delta: float) -> void:
	#if die, die
	if health <= 0:
		die()
		
	if position.y <= -5:
		die()
	
	#find player
	var player = $"../../Player/Body"
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if jump and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump = false

	#LOOK AT PLAYER
	var temp_y = rotation_degrees.y
	var rotdegy_corrected
	look_at(player.global_position)
	
	#negative positive weirdness correction
	if temp_y >= 90 and rotation_degrees.y <= -90:
		rotdegy_corrected = rotation_degrees.y + 360
	elif rotation_degrees.y >= 90 and temp_y <= -90:
		temp_y += 360
		rotdegy_corrected = rotation_degrees.y
	else:
		rotdegy_corrected = rotation_degrees.y
		
	#make turn
	
	#slower option (semi broken):
	#rotation_degrees = Vector3(0, ((rotdegy_corrected + temp_y * 10) / 11), 0)
	
	#quicker turning (works)
	rotation_degrees = Vector3(0, rotation_degrees.y, 0)

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := movement_decision
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	#--------------------------ATTACK & DAMAGE-------------------------------
	
	for i in range(get_slide_collision_count()):
		var collider = get_slide_collision(i).get_collider()
			
		#debug
		#print(collider.name)
		
		#if thing im colliding with is in enemy folder, take damage as player
		if collider.name == "Body":
			if not collider.ground_pound and not collider.on_high_jump:
				collider.health -= 1
				sound_cooldown -= delta
				
				if sound_cooldown <= 0:
					SoundSystem.play_audiostream(player_damage_sound, 0.0, 1.0)
					sound_cooldown = sound_cooldown_go_back_to
			#if randf_range(0, 10) < 1:
				#HEALTH -= 10


func _on_timer_timeout() -> void:
	jump = true # Replace with function body.
	$Timer.wait_time = randf_range(0, 3)
	set_collision_mask_value(2, true)
	#reset speed if got ground pounded
	SPEED = speed_backup
	
	#decide which direction enemy is going in
	var i = randf_range(0, 10)
	if i < 1:
		movement_decision = Vector2(1, 0)
	elif i < 2:
		movement_decision = Vector2(-1, 0)
	elif i < 2.5:
		movement_decision = Vector2(0, 1)
	else:
		movement_decision = Vector2(0, -1)
		
func take_damage(damage) -> void:
	SoundSystem.play_audiostream(damage_sound)
	health -= damage

func die() -> void:
	SignalBus.enemy_died.emit()
	SoundSystem.play_audiostream(death_sound, .17)
	queue_free() # Replace with function body.
	
func knockback() -> void:
	health -= 50
	set_collision_mask_value(2, false)
	movement_decision = Vector2(0, 1)
	$Timer.start(3)
	SPEED = 20

func stay_still(): 
		SPEED = 0
		speed_backup = 0
		
func allow_movement(): 
		SPEED = speed_backup2
		speed_backup = speed_backup2
