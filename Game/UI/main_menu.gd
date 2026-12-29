extends Control

# TODO: CHANGE NEXT SCENE TO LEVEL SELECTION
@export var next_scene: String

func _ready() -> void:
	SceneManager.current_scene = get_tree().current_scene
	get_tree().paused = false

func play() -> void:
	#get_tree().change_scene_to_node(next_scene.instantiate())
	SceneManager.change_scene(next_scene)
	pass
	
func settings() -> void:
	# Make settings menu
	print_debug("Settings button clicked")
	pass
	
func exit() -> void:
	get_tree().quit()
