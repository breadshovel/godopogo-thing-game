class_name Player extends Node3D

var controller: PlayerController
var body_gloposition: Vector3:
	get:
		return controller.global_position

var ran_out_of_time = false
#var pizza_amount = 3
var egg_shells = 0
var is_on_floor: bool

signal player_died
signal inventory_instantiated

var inventory: PlayerInventory
var already_loaded: bool = false

#attributes / flags
var extra_health

func apply_flags():
	#print("GOT HERE")
	#print(GameState.shotgun_obtained)
	#extra_health = GameState.extra_health
	$Body.pizza_stats.eat_time = GameState.pizza_stats.eat_time
	$Body.Constants.SPEED = GameState.player_speed
	#print(inventory.weapons)
	
	#genuine burger code vvvvvvv
	if GameState.shotgun_obtained and not inventory.weapons.has("Shotgun"): inventory.weapons.append("Shotgun")
	if GameState.dodgeball_obtained and not inventory.weapons.has("Dodgeball"): inventory.weapons.append("Dodgeball")
	#print(inventory.weapons)
	
	egg_shells = GameState.egg_shells
	#pizza_amount = GameState.player_pizza_amount
	#$Gun.shots_amount = GameState.shots_amount
	#$Gun.ammo_rounds = GameState.ammo_rounds

#literally just set starting point
func _ready() -> void:
	if already_loaded: return
	already_loaded = true
	
	inventory = PlayerInventory.new($Gun)
	apply_flags()
	inventory_instantiated.emit(inventory)
	controller = $Body
	controller.init(manage_starting_health(), $Body/groundpoundcollision/CollisionShape3D)
	$"../enemies".all_enemies_dead.connect(wave_end_stats_modify)
	SignalBus.enemy_died.connect(enemy_kill_payout)

func _exit_tree() -> void:
	if inventory:
		inventory.free()
		inventory = null
	
	if SignalBus.enemy_died.is_connected(enemy_kill_payout):
		SignalBus.enemy_died.disconnect(enemy_kill_payout)
		
func _process(delta: float) -> void:
	if $"..".game_start:
		if (controller.health <= 0) or ran_out_of_time:
			if ran_out_of_time: pass#print("ran_out_of_time was true")
			if (controller.health <= 0): pass#print("player health was 0")
			player_died.emit()
			SoundSystem.check_death_sequence(self, $"../CanvasLayer/DeathScreen", delta, $"../InGameTimer".time_left)
			return
			
	controller.input_update(delta)

func _physics_process(delta: float) -> void:
	if $"..":
		controller.physics_control(delta)

func ground_pound() -> bool:
	return controller.ground_pound
	
func take_damage(damage: float):
	controller.health -= damage

func manage_starting_health():
	if controller.health:
		return controller.health
	else:
		return 100


func _on_in_game_timer_timeout() -> void:
	ran_out_of_time = true
	#print("GO HERE")
	#print("timer ran out")
	
func wave_end_stats_modify():
	if $"../enemies".time_left_at_end > 10:
		extra_health_managment(($"../enemies".time_left_at_end - 10) * 2)
		egg_shells+=200
		SignalBus.announce("HEALTH BONUS: +" + str(int(($"../enemies".time_left_at_end - 10) * 2)) + " HEALTH\n"+"EGG SHELL BONUS: + 200", 1, Vector2(0, 0))
		GameState.player_health = $"../Player/Body".health
	
#does the math for adding health beyond a full healthbar
#written by truman 11/23/2026
func extra_health_managment(added_health):
	
	#if extra_health:
		#if controller.health >= 100:
			#controller.health += (added_health / 2)
		#
		#elif (controller.health + added_health) > 100:
			#var difference = (100 - controller.health)
			#var extra = (added_health - difference) / 2
			#
			#controller.health = 100 + extra
			#
		#else:
			#controller.health += added_health
			#
		#if controller.health > 200: controller.health = 200 
	#else:
	controller.health += added_health
	if controller.health > GameState.max_health: controller.health = GameState.max_health
	
	print(controller.health)
	print(GameState.max_health)
	
func enemy_kill_payout():
	egg_shells += int($"../ComboSystem".eggshells_payout() * $"../InGameTimer".start_amount / $"../InGameTimer".time_left)
	if $"../ComboSystem".in_combo:
		
		$"../InGameTimer".start($"../InGameTimer".time_left + 1)
	
		SignalBus.announce("COMBO " + str($"../ComboSystem".displayed_combo_count) + "\n" + 
						   "+" + str(egg_shells) + " SCORE" + "\n" +
						   "+1 TIME", 1, Vector2(randf_range(-200, 200), randf_range(-100, 300)))
