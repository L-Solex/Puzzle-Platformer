extends Node

var current_scene: Node
var previous_scene: Node
var transition

const scenes: Dictionary[String, PackedScene] = {
	"MainMenu": preload("uid://c2tj5fqxnf11e"),
	"LevelSelect": preload("uid://bqaeb73km0rw3"),
	"Settings": null,
	"Level1": null,
	"Level2": null,
	"Level3": null,
	"Level4": null,
	"TestScene": preload("uid://cc36lb50b13sl")
}

func _ready() -> void:
	# NOTE: DO NOT DO THIS
	#current_scene = get_tree().current_scene
	pass

func change_scene(next_scene: String):
	var new_scene: Node = scenes.get(next_scene).instantiate()
	previous_scene = current_scene
	current_scene = new_scene
	get_tree().change_scene_to_node(new_scene)
	
	print_debug("Current scene: " + current_scene.name)
	print_debug("Previous scene: " + previous_scene.name)
	pass
