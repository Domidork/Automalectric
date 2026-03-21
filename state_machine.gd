extends Node

var states : Dictionary = {}
var current_state : State
var initial_state
#@export var initial_state : State
#@onready var initial_state = get_node("normal")

func _ready() -> void:
	for child in get_children():
		states[child.name.to_lower()] = child
	initial_state = states['normal']
	current_state = initial_state
		
func _process(delta: float) -> void:
	if current_state:
		current_state.Update()
		
func change_state(old_state : State, new_state_name : String):
	var new_state = states.get(new_state_name.to_lower())
	
	if current_state:
		current_state.Exit()
		
	new_state.Enter()
	current_state = new_state
