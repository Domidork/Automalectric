extends Control

var prev_placing = false
@onready var gen_button = $CanvasLayer/VBoxContainer/generator_button
@onready var zapper_button = $CanvasLayer/VBoxContainer/zapper_button
@onready var fsm = $"../fsm"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gen_button.button_up.connect(_on_gen_button_up)
	zapper_button.button_up.connect(_on_zapper_button_up)
	gen_button.mouse_entered.connect(_on_mouse_entered)
	zapper_button.mouse_entered.connect(_on_mouse_entered)
	gen_button.mouse_exited.connect(_on_mouse_exited)
	zapper_button.mouse_exited.connect(_on_mouse_exited)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#GENERATOR SIGNALS
func _on_gen_button_up() -> void:
	Globals.selected_build = 'generator'
#----------------------------------------

#ZAPPER SIGNALS
func _on_zapper_button_up() -> void:
	Globals.selected_build = 'zapper'
#----------------------------------------

#SIGNALS FOR ALL BUTTONS
func _on_mouse_entered() -> void:
	prev_placing = Globals.placing
	if Globals.placing == true:
		fsm.change_state(fsm.current_state, 'normal')
	Globals.placing = false


func _on_mouse_exited() -> void:
	if prev_placing == true:
		Globals.placing = true
		fsm.change_state(fsm.current_state, 'placing')
#______________________________________
