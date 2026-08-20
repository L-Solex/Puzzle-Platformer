extends CharacterBody2D
@onready var sprite_2d: AnimatedSprite2D = %Sprite2D


const SPEED = 500.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		if velocity.y != 0.0:
			sprite_2d.set_animation("Jump")
			#print("I'm jumping/in the air!")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
		sprite_2d.play("Move")
		if velocity.x < 0:
			sprite_2d.flip_h = true
		else:
			sprite_2d.flip_h = false
	elif velocity.x == 0 and velocity.y == 0:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		sprite_2d.play("Idle")

	move_and_slide()
