class_name Checkpoint_Component extends Node2D

@export var sprite: AnimatedSprite2D
@export var checkpoint_spawn: Marker2D
@export var item_sprite: item_sprite_component

var activated: bool = false

func _ready() -> void:
	sprite.play("CheckpointBefore")
	
func activate_checkpoint(body: CharacterBody2D):
	if body:
		activated = true
		body.spawn_position = checkpoint_spawn.global_position
		if activated == true:
			item_sprite.set_sprite()
