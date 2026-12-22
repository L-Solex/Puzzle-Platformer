extends button_activation_comp

#@export var connection: Node2D

func _on_button_body_entered(body: Node2D) -> void:
	if body:
		activate_button()
		#print_debug("The button is activated: ", activated)


func _on_green_button_body_exited(body: Node2D) -> void:
	if body:
		deactivate_button()
		#print_debug("The button is activated: ", activated)
	else:
		return
