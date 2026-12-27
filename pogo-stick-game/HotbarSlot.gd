class_name HotbarSlot extends Sprite2D

static var REGISTER_SLOTS: Signal = SignalBus.signal_create("register_slot")
static var REGISTERED: Signal = SignalBus.signal_create("registered", [
	{ "name": "slot", "type": TYPE_OBJECT }
])

var hotbar_images = {
	"Pistol" = {"not_held" = preload("res://Textures/pistol hotbar.png"), "held" = preload("res://Textures/pistol hotbar held.png")},
	"Shotgun" = {"not_held" = preload("res://Textures/shotgun hotbar.png"), "held" = preload("res://Textures/shotgun hotbar held.png")},
	"Dodgeball" = {"not_held" = preload("res://Textures/dodgeball hotbar.png"), "held" = preload("res://Textures/dodgeball hotbar held.png")},
}

@export var ITEM_HOTBAR_NOT_HELD: Resource
@export var ITEM_HOTBAR_HELD: Resource
@export var SLOT_NUMBER: int

@onready var player = $"../../../Player"

func _ready() -> void:
	player.inventory_instantiated.connect(slot_visibility)
	REGISTER_SLOTS.connect(func(): REGISTERED.emit(self))
	
func slot_visibility(inventory):
	print('ho')
	if SLOT_NUMBER > inventory.weapons.size() - 1:
		visible = false
	else:
		visible = true
		print(inventory.weapons)
		ITEM_HOTBAR_HELD = hotbar_images[inventory.weapons[SLOT_NUMBER]]["held"]
		ITEM_HOTBAR_NOT_HELD = hotbar_images[inventory.weapons[SLOT_NUMBER]]["not_held"]
		
		if inventory.current_slot == SLOT_NUMBER: 
			texture = ITEM_HOTBAR_HELD
		else:
			texture = ITEM_HOTBAR_NOT_HELD
		
