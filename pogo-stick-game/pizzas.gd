extends Node

const PIZZA = preload("res://pizza.tscn")
const PIZZARIA = preload("res://pizzaria.tscn")
const AMMORIA = preload("res://ammoria.tscn")
const ITEM_SHOP_BUILDING = preload("res://item_shop_building.tscn")

var yellow = true
var spawn_distance

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pizza_spawn_timer_timeout() -> void:
	if get_child_count() == 1:
		if randf_range(0, 1) >= .5:
			SpawnSystem.spawn_objects(PIZZARIA, 1, $".", 0, false, $"../Player/Body".position)
			SignalBus.announce("A PIZZARIA HAS OPENED", 1, Vector2(0, 0))
			yellow = true
		else:
			SpawnSystem.spawn_objects(AMMORIA, 1, $".", 0, false, $"../Player/Body".position)
			SignalBus.announce("AN AMMO DEPOT HAS OPENED", 1, Vector2(0, 0))
			yellow = false
	$PizzaSpawnTimer.start_pizza_timer()
#	pizza # Replace with function body.

func spawn_item_shop():
	var item_shop = ITEM_SHOP_BUILDING.instantiate()
	add_child(item_shop)
	item_shop.position = $"../Player".position
	item_shop.position.x += 10
	item_shop.rotation.y = $"../Player/Body".rotation.y
	
	
