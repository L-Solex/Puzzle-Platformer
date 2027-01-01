extends RigidBody2D

var reset_position_check: bool = false
var initial_position: Transform2D

func _ready() -> void:
	initial_position = global_transform
	
func reset_position() -> void:
	reset_position_check = true

func _integrate_forces(_state: PhysicsDirectBodyState2D) -> void:
	if reset_position_check == true:
		global_transform = initial_position
		reset_position_check = false
		
