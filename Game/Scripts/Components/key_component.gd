class_name KeyComponent extends Node2D

@export var key_color: String
@export var parent_node: Node2D

func collect_key(body: CharacterBody2D) -> void:
	GlobalSignals.update_inventory_ui.emit(key_color)
	GlobalSignals.play_coin_sfx.emit()
	body.inventory.get_or_add(key_color + "Key", 1)
	parent_node.queue_free()
	print_debug(body.inventory)
