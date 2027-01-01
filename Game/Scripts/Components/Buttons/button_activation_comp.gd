class_name button_activation_comp extends Node2D

@export var needs_constant_pressure: bool
@export var root: Area2D
@export var sprite: AnimatedSprite2D
@export var item_sprite_comp: item_sprite_component
@export var activate_sfx: AudioStreamPlayer
@export var deactivate_sfx: AudioStreamPlayer

var activated: bool = false

signal button_activated
signal button_deactivated

func _ready() -> void:
	sprite.play("ButtonUp")

func activate_button(body: Node2D):
	if body is CharacterBody2D or RigidBody2D:
		activated = true
		
		if activated == true:
			item_sprite_comp.set_sprite()
			#GlobalSignals.button_activated.emit()
			activate_sfx.play()
			await activate_sfx.finished
			activate_sfx.process_mode = Node.PROCESS_MODE_DISABLED
			button_activated.emit()

func deactivate_button(body: Node2D):
	if body is CharacterBody2D or RigidBody2D:
		if needs_constant_pressure == true:
			activated = false
			item_sprite_comp.reset_sprite()
			deactivate_sfx.play()
			activate_sfx.process_mode = Node.PROCESS_MODE_INHERIT
			button_deactivated.emit()
