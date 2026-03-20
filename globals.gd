extends Node

var placing = false
var place_overlapping = false
var selected_build = 'generator'
var build_sprites = {'generator': ["res://generator.png", 0.08, "res://generator.tscn"], 'zapper': ["res://zapper.png", 0.055, "res://zapper.tscn"]}
var structure_index = 0
