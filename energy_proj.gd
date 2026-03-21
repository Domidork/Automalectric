extends CharacterBody2D

const SPEED = 75

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	self.velocity = Vector2(SPEED, 0).rotated(self.rotation)
	move_and_slide()
