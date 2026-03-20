extends Control

var prev_placing = false
#CONNECT SIGNAL PLEASE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_close_button_button_up() -> void:
	$"..".visible = false


func _on_mouse_entered() -> void:
	prev_placing = Globals.placing
	Globals.placing = false


func _on_mouse_exited() -> void:
	if prev_placing == true:
		Globals.placing = true
