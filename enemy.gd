extends PathFollow2D
class_name enemy

var health = 10
var speed = 0.0005
@onready var shot_area = get_node('shot_detector')

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shot_area.body_entered.connect(_on_shot_area_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if self.health <= 0:
		die()
	self.progress_ratio += speed
	
func take_damage(damage: int):
	self.health -= damage
	
func die():
	self.queue_free()

func _on_shot_area_entered(body: Node2D):
	if body.is_in_group('projectiles'):
		self.take_damage(5)
