extends CharacterBody2D


const SPEED = 80.0
signal mode_toggled
@onready var fsm = get_node('fsm')
@onready var tool = $held_thing


func _ready() -> void:
	pass

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var x_direction := Input.get_axis("ui_left", "ui_right")
	if x_direction:
		velocity.x = x_direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	var y_direction := Input.get_axis("ui_up", "ui_down")
	if y_direction:
		velocity.y = y_direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()
	
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("ui_accept"):
		if fsm.current_state == fsm.states['normal']:
			fsm.change_state(fsm.current_state, 'placing')
		elif fsm.current_state == fsm.states['placing']:
			fsm.change_state(fsm.current_state, 'normal')
		#if fsm.current_state == get_node('fsm').states['normal']:
			#fsm.change_state(get_node("fsm/normal"), 'placing')
		#elif fsm.current_state == get_node('fsm').states['placing']:
			#fsm.change_state(get_node("fsm/placing"), 'normal')
		Globals.placing = !Globals.placing
		mode_toggled.emit()
		
	tool.position = to_local(get_global_mouse_position()).normalized() * 15
	tool.look_at(get_global_mouse_position())
	tool.rotation += 35
		
	if Globals.placing == true and Input.is_action_just_pressed("click") and not Globals.place_overlapping:
		place_object()
	
	#if Globals.placing == true:
		#fsm.change_state(get_node("fsm/normal"), 'placing')
		##show_indicator()
	#else:
		#hide_indicator()

func show_indicator():
	$Indicator.visible = true
	var texture = Globals.build_sprites[Globals.selected_build][0]
	var size = Globals.build_sprites[Globals.selected_build][1]
	$Indicator.texture = load(texture)
	$Indicator.scale = Vector2(size, size)

func hide_indicator():
	$Indicator.visible = false
	
func place_object():
	var new_obj = load(Globals.build_sprites[Globals.selected_build][2]).instantiate()
	new_obj.global_position = $Indicator.global_position
	get_parent().add_child(new_obj)
