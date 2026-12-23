extends Control

@export var next_scene: PackedScene

func play() -> void:
	get_tree().change_scene_to_packed(next_scene)
	pass
	
func settings() -> void:
	# Make settings menu
	pass
	
func exit() -> void:
	get_tree().quit()
