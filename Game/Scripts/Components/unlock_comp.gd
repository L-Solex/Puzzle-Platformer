class_name UnlockComponent extends Node2D

# TODO: FIGURE OUT WHAT THE UNLOCK KEY TYPE NEEDS TO BE
@export var unlock_key: Node2D
@export var parent_node: Node2D
@export var player: CharacterBody2D
@export var key_color: String

func unlock(body: CharacterBody2D) -> void:
	if body.inventory.has(key_color + "Key"):
		parent_node.queue_free()
		body.inventory.erase(key_color)
		GlobalSignals.remove_key_ui.emit(key_color)
	else:
		print_debug("Door cannot be unlocked")
		return
	pass
