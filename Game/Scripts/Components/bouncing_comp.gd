class_name bouncing_comp extends Node2D

@export var bounce_force: float = -700

func _on_activate_spring_area_body_entered(body: Node2D) -> void:
	#print_debug("Body has entered the spring activation area")
	if body is CharacterBody2D:
		body.velocity.y = bounce_force

func _on_activate_spring_area_body_exited(_body: Node2D) -> void:
	pass # Replace with function body.
