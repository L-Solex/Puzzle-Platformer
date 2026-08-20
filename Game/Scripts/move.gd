extends States

@onready var player: CharacterBody2D = get_parent().get_parent()

func physics_update(delta: float) -> void:
	if player.input_dir == Vector2.ZERO:
		state_machine.change_state("idle")
	
	player.move(400, 20, delta)
	player.move_and_slide()
