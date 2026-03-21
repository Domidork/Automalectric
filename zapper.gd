extends StaticBody2D

@onready var energy_ball = preload("res://energy_ball.tscn")
@onready var spawner = $spawner

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func fire():
	var ball = energy_ball.instantiate()
	ball.rotation = 20
	ball.position = spawner.global_position
	get_parent().add_child(ball)


func _on_shot_cooldown_timeout() -> void:
	fire()
