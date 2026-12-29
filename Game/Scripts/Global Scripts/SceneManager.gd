extends Node

var current_scene: Node
var previous_scene: Node
var transition

func _ready() -> void:
	# NOTE: DO NOT DO THIS
	#current_scene = get_tree().current_scene
	pass

func change_scene(next_scene: Node):
	previous_scene = current_scene
	current_scene = next_scene
	get_tree().change_scene_to_node(next_scene)
	
	print_debug("Current scene: " + current_scene.name)
	print_debug("Previous scene: " + previous_scene.name)
	pass
