class_name item_sprite_component extends Node2D

@export var root: Node2D
@export var sprite: AnimatedSprite2D

@export var starting_sprite_name: String
@export var other_sprite_name: String

func _ready() -> void:
	sprite.play(starting_sprite_name)
	
func set_sprite():
	if sprite.animation == starting_sprite_name:
		sprite.play(other_sprite_name)
	else:
		#sprite.play(starting_sprite_name)
		return

func reset_sprite():
	if sprite.animation == other_sprite_name:
		sprite.play(starting_sprite_name)
	else:
		return
