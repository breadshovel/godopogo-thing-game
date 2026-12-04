class_name HotbarSlot extends Sprite2D

static var REGISTER_SLOTS: Signal = SignalBus.signal_create("register_slot")
static var REGISTERED: Signal = SignalBus.signal_create("registered", [
	{ "name": "slot", "type": TYPE_OBJECT }
])

@export var ITEM_HOTBAR_NOT_HELD: Resource
@export var ITEM_HOTBAR_HELD: Resource
@export var SLOT_NUMBER: int

func _ready() -> void:
	REGISTER_SLOTS.connect(func(): REGISTERED.emit(self))
