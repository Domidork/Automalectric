extends Node2D

var enemy1 = preload("res://enemy1.tscn")
var enemy_ident = {'enemy1': enemy1}
@onready var enemy_timer = $enemy_cooldown

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_enemies('enemy1', 5)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func sleep(seconds: int):
	enemy_timer.wait_time = seconds
	enemy_timer.start()
	return enemy_timer.timeout
	
	

func spawn_enemies(type_str: String, count: int):
	var enemy_type = enemy_ident[type_str]
	for i in range(count):
		get_parent().add_child(enemy_type.instantiate())
		await sleep(1)
