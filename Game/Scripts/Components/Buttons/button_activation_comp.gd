class_name button_activation_comp extends Node2D

@export var needs_constant_pressure: bool
@export var root: Area2D
@export var sprite: AnimatedSprite2D
@export var item_sprite_comp: item_sprite_component

var activated: bool = false

signal button_activated
signal button_deactivated

func _ready() -> void:
	sprite.play("ButtonUp")

func activate_button():
	activated = true
	
	if activated == true:
		item_sprite_comp.set_sprite()
		#GlobalSignals.button_activated.emit()
		button_activated.emit()

func deactivate_button():
	if needs_constant_pressure == true:
		activated = false
		item_sprite_comp.reset_sprite()
		button_deactivated.emit()
