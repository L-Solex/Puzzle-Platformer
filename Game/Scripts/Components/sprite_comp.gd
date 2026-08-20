class_name sprite_comp extends Node2D

@export var player: CharacterBody2D
@export var sprite: AnimatedSprite2D

func _ready() -> void:
	GlobalSignals.decrease_health.connect(hurt_sprite)

func set_sprite():
	if player.velocity.x != 0:
		sprite.play("Move")
		if player.velocity.x > 0:
			sprite.flip_h = false
		elif player.velocity.x < 0:
			sprite.flip_h = true
		
	if player.velocity.x == 0:
		sprite.play("Idle")
	
	if not player.is_on_floor():
		sprite.play("Jump")
		

func hurt_sprite():
	print_debug("Running hurt_sprite")
	sprite.play("Hurt")
	#await get_tree().create_timer(1).timeout
	#set_sprite()
