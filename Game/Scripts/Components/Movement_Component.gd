class_name movement_component extends Node2D

@export var player: CharacterBody2D
@export var SPEED: float = 400
@export var jump_velocity: float = -375
#@export var ACCELERATION: float = 0.2
#@export var FRICTION: float = 0.8
@export var jump_sfx: AudioStreamPlayer2D

var direction: Vector2 = Vector2.ZERO

func detect_movement(_delta):
	#var movement_dir = Input.get_vector("move_left", "move_right", "jump", "crouch")
	var movement_dir = Input.get_axis("move_left", "move_right")
	
	if Input.is_action_just_pressed("jump") and player.is_on_floor():
		player.velocity.y = jump_velocity
		jump_sfx.play()
	
	if movement_dir:
		player.velocity.x = SPEED * sign(movement_dir)
		#player.velocity.x = lerp(player.velocity.x, SPEED * movement_dir, ACCELERATION)
		#player.velocity.x = move_toward(player.velocity.x, SPEED * movement_dir, ACCELERATION * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0.0, SPEED)
		#player.velocity.x = lerp(player.velocity.x, 0.0, FRICTION)
		#player.velocity.x = move_toward(player.velocity.x, 0.0, delta)
		
