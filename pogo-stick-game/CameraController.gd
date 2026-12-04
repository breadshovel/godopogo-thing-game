extends Camera3D

# CameraController
# written by: zmopd 21/11/26

var player: Player
const SENSITIVITY: float = PlayerController.Constants.MOUSE_SENSITIVITY

var updating_view: bool
var updating_y: bool
var first_person: bool
var cam_offset: Transform3D
var stored_plr_offset: Transform3D
var store_y: float

var pitch: float = 0.0
const MIN_PITCH: float = deg_to_rad(-89.0)
const MAX_PITCH: float = deg_to_rad(5.0)
const FIRST_PERSON_VIEW: Vector3 = Vector3(0, 1, 0.2)

func to_player_third_person():
	if (!updating_view):
		return
		
	stored_plr_offset.origin.x = player.controller.transform.origin.x
	stored_plr_offset.origin.z = player.controller.transform.origin.z
	stored_plr_offset.origin.y = store_y
	stored_plr_offset.basis = player.controller.basis
		
	var previous_y = global_position.y
	global_transform = stored_plr_offset * cam_offset
	if (!updating_y):
		global_position.y = previous_y

func to_player_first_person():
	if (!updating_view):
		return
	global_transform = player.controller.transform.translated_local(FIRST_PERSON_VIEW)

func _ready():
	updating_view = true
	updating_y = true
	first_person = false
	
	player = get_parent()
	# Wait for player to load
	await player.ready
	stored_plr_offset = player.controller.transform
	
	PlayerController.Constants.ON_HJUMPED.connect(func(_c): updating_y = false)
	PlayerController.Constants.ON_HJUMP_ENDED.connect(func(_c): 
		updating_y = true)
	cam_offset = player.controller.global_transform.affine_inverse() * global_transform

	SignalBus.pizzaria_entered.connect(set_y_building)
	SignalBus.pizzaria_exited.connect(set_y_ground)

func _process(_d: float):
	if first_person:
		to_player_first_person()
	else:
		to_player_third_person()
	#print(stored_plr_offset.origin.y)
	
	#if player.is_on_floor:
	#	set_cam_y()

func _unhandled_input(event: InputEvent):
	if (updating_view) && (event is InputEventMouseMotion):
		player.controller.rotate_y(-event.screen_relative.x * SENSITIVITY)
		
		var pitch_delta = -event.screen_relative.y * SENSITIVITY
		var new_pitch = clampf(pitch + pitch_delta, MIN_PITCH, MAX_PITCH)
		var delta = new_pitch - pitch
		pitch = new_pitch
		cam_offset = cam_offset.rotated(Vector3.RIGHT, delta)

func set_cam_y(y):
	store_y = y
	#print(store_y)

func set_y_building():
	store_y = 26.3411254882813
	
func set_y_ground():
	store_y = 1.57673406600952
