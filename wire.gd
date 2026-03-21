extends Node2D

var completed = false
var final_pos : Vector2
@onready var index = $"../click_area".index

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _draw():
	if not completed:
		draw_line(self.position, to_local(get_global_mouse_position()), Color.BLACK, 2, false)
	else:
		draw_line(self.position, final_pos, Color.BLACK, 2, false)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if Globals.connecting == true and Globals.connecting_from == get_parent():
	print("connecting_from:", Globals.connecting_from)
	print("index:", index)

	if Globals.connecting == true and Globals.connecting_from == index:	
		queue_redraw()
		completed = false
		if Input.is_action_just_pressed("click"):
			Globals.connecting = false
			completed = true
			var final_pos = to_local(get_global_mouse_position())
