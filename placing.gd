extends State
class_name placing

@onready var tool = $"../../held_thing"

func Enter():
	#Shows correct placing indicator
	var indicator = $"../../Indicator"
	indicator.visible = true
	var texture = Globals.build_sprites[Globals.selected_build][0]
	var size = Globals.build_sprites[Globals.selected_build][1]
	indicator.texture = load(texture)
	indicator.scale = Vector2(size, size)
	tool.texture = load("res://Sprites/blueprint_sprite.png")
	Globals.can_click_obj = false

func Exit():
	get_parent().get_parent().get_node('Indicator').visible = false
	Globals.can_click_obj = true
	
func Update():
	#Shows correct placing indicator
	var indicator = $"../../Indicator"
	indicator.visible = true
	var texture = Globals.build_sprites[Globals.selected_build][0]
	var size = Globals.build_sprites[Globals.selected_build][1]
	indicator.texture = load(texture)
	indicator.scale = Vector2(size, size)
