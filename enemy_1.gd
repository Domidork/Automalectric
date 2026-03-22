extends enemy


func _on_shot_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group('projectiles'):
		self.take_damage(5)
