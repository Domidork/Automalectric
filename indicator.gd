extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globals.placing == true:
		self.global_position = get_global_mouse_position()
		self.global_position += Vector2(0, -7)
		var laps = check_overlaps()
		if laps == true:
			self.modulate = '#f0002186'
		else:
			self.modulate = 'ffffff87'

func check_overlaps():
	var overlaps = $Area2D.get_overlapping_bodies()
	if overlaps:
		Globals.place_overlapping = true
		return true
	Globals.place_overlapping = false
	return false
	#for obj in overlaps:
		#if obj.is_in_group('objects') or obj.is_in_group('player'):
			#return true
	#return false
