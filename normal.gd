extends State
class_name normal

@onready var tool = $"../../held_thing"

func Enter():
	tool.texture = load("res://Sprites/axe_sprite.png")
