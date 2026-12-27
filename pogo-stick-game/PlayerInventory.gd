class_name PlayerInventory extends Object

const SLOT_SELECT_LEFT:		StringName = "scroll_up"
const SLOT_SELECT_RIGHT:	StringName = "scroll_down"

var min_slot: int = 0
var max_slot: int = 1
var current_slot: int = 0

var hotbar_slots: Dictionary[int, HotbarSlot] 
var gun_object: Gun

var weapons = [
	"Pistol",
]

#all weapons in game so far
#	"Pistol"
#	"Shotgun"
#

func select_slot(slot_number: int):
	if not is_instance_valid(gun_object): return
	if hotbar_slots.has(current_slot) and is_instance_valid(hotbar_slots[current_slot]):
		hotbar_slots[current_slot].texture = hotbar_slots[current_slot].ITEM_HOTBAR_NOT_HELD
	hotbar_slots[slot_number].texture = hotbar_slots[slot_number].ITEM_HOTBAR_HELD
	current_slot = slot_number
	gun_object.set_gun(weapons[current_slot])

func handle_input(action_name: StringName, inp_state: InputEater.InputState, _delta_time: float):
	max_slot = weapons.size() - 1
	#print(max_slot)
	#print(current_slot)
	
	if inp_state != InputEater.InputState.JustPressed: return

	if action_name == SLOT_SELECT_LEFT:
		if current_slot == min_slot:
			return
		select_slot(current_slot - 1)
	elif action_name == SLOT_SELECT_RIGHT:
		if current_slot == max_slot:
			return
		select_slot(current_slot + 1)

func handle_slot_registration(slot: HotbarSlot):
	hotbar_slots[slot.SLOT_NUMBER] = slot
	if slot.SLOT_NUMBER == min_slot:
		select_slot(min_slot)

	if slot.SLOT_NUMBER > max_slot: max_slot = slot.SLOT_NUMBER

func cleanup():
	if InputEater.ACTION_TRIGGERED.is_connected(handle_input):
		InputEater.ACTION_TRIGGERED.disconnect(handle_input)
	if HotbarSlot.REGISTERED.is_connected(handle_slot_registration):
		HotbarSlot.REGISTERED.disconnect(handle_slot_registration)
	hotbar_slots.clear()

func _notification(what: int):
	if what == NOTIFICATION_PREDELETE:
		cleanup()

func _init(gun: Gun):
	gun_object = gun
	InputEater.ACTION_TRIGGERED.connect(handle_input)
	HotbarSlot.REGISTERED.connect(handle_slot_registration)

	HotbarSlot.REGISTER_SLOTS.emit()
	#max_slot = weapons.size() - 1
	#select_slot(current_slot)
