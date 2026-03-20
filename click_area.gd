extends Area2D

var mouse_in = false
var index = 0
signal ui_up

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	index = Globals.structure_index
	Globals.structure_index += 1
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)
	self.ui_up.connect(_on_other_ui_up)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed('click') and mouse_in == true:
		$"../CanvasLayer".visible = !$"../CanvasLayer".visible
		ui_up.emit(index)


func _on_mouse_entered() -> void:
	mouse_in = true


func _on_mouse_exited() -> void:
	mouse_in = false
	
func _on_other_ui_up(other_index) -> void:
	if index != other_index:
		$"../CanvasLayer".visible = false
