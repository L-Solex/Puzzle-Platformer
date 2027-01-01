extends RigidBody2D

var reset_position_check: bool = false
var initial_position: Transform2D
var max_fall_speed: float = 500.0

func _ready() -> void:
	initial_position = global_transform
	
func reset_position() -> void:
	reset_position_check = true

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.y > max_fall_speed:
		state.linear_velocity.y = max_fall_speed
		
	if reset_position_check == true:
		global_transform = initial_position
		# No clue if the following does anything
		state.linear_velocity = Vector2.ZERO
		state.angular_velocity = 0.0
		reset_position_check = false
		
