extends Area2D

var mouse_in = false
var index = 0
var ui_part
signal ui_up

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	index = Globals.structure_index
	Globals.structure_index += 1
	self.ui_part = get_node("../object_ui_layer")
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)
	#self.ui_up.connect(_on_other_ui_up)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed('click') and mouse_in == true and Globals.can_click_obj:
		var other_objs = get_tree().get_nodes_in_group('object_ui')
		for obj in other_objs:
			obj.visible = false
		$"../object_ui_layer".visible = !$"../object_ui_layer".visible
		ui_up.emit(index)


func _on_mouse_entered() -> void:
	mouse_in = true


func _on_mouse_exited() -> void:
	mouse_in = false

func _on_button_button_up() -> void:
	pass # Replace with function body.
