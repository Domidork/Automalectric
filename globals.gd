extends Node

var placing = false
var can_click_obj = true
var connecting = false
var connecting_from = 0
var place_overlapping = false
var selected_build = 'generator'
var build_sprites = {'generator': ["res://Sprites/generator.png", 0.08, "res://generator.tscn"], 'zapper': ["res://Sprites/zapper.png", 0.055, "res://zapper.tscn"]}
var structure_index = 0
var unalloc_energy = 0
