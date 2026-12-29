extends Node

@onready var main_menu: PackedScene = preload("uid://c2tj5fqxnf11e")
@onready var main_menu_node: Node = main_menu.instantiate()

func _unhandled_input(event: InputEvent) -> void:
	if SceneManager.current_scene == main_menu_node and event.is_action_pressed("pause"):
		return
	elif SceneManager.current_scene != main_menu_node and event.is_action_pressed("pause"):
		# TODO: OPEN PAUSE MENU
		pass
