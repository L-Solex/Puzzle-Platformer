extends States

@onready var player: CharacterBody2D = get_parent().get_parent()

func physics_update(delta: float) -> void:
	if player.input_dir != Vector2.ZERO:
		state_machine.change_state("move")
	
	player.move(0, 15, delta)
	player.move_and_slide()
