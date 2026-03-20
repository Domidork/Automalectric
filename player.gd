extends CharacterBody2D


const SPEED = 80.0
signal mode_toggled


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
		Globals.placing = !Globals.placing
		mode_toggled.emit()
		
	if Globals.placing == true and Input.is_action_just_pressed("click") and not Globals.place_overlapping:
		place_object()
	
	if Globals.placing == true:
		show_indicator()
	else:
		hide_indicator()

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
