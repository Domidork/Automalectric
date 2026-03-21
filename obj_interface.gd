extends Control

var prev_placing = false
@onready var index = $"../../click_area".index
@onready var connect_button = $Button
#CONNECT SIGNAL PLEASE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.mouse_entered.connect(_on_mouse_entered)
	self.mouse_exited.connect(_on_mouse_exited)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.placing == true:
		Globals.connecting = false
		connect_button.text = 'Connect'
	


func _on_close_button_button_up() -> void:
	$"..".visible = false


func _on_mouse_entered() -> void:
	prev_placing = Globals.placing
	Globals.placing = false


func _on_mouse_exited() -> void:
	if prev_placing == true:
		Globals.placing = true


func _on_button_button_up() -> void:
	if Globals.connecting == false:
		connect_button.text = 'Cancel'
		Globals.placing = false
		Globals.connecting = true
		Globals.connecting_from = index
	elif Globals.connecting == true and Globals.connecting_from == index:
		Globals.connecting = false
		Globals.connecting_from = -1
		connect_button.text = 'Connect'
	else:
		Globals.connecting = false


func _on_focus_exited() -> void:
	$"..".visible = false
