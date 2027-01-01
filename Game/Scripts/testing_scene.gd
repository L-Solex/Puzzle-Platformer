extends Node2D

@export var coin_sfx: AudioStreamPlayer
@export var pause_menu: Control

func _ready() -> void:
	GlobalSignals.play_coin_sfx.connect(coin_sfx.play)
	pause_menu.unpause.connect(pause_unpause)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		pause_unpause()

func pause_unpause() -> void:
	get_tree().paused = !get_tree().paused
	pause_menu.visible = !pause_menu.visible

func _on_kill_box_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and body.has_method("die"):
		#get_tree().reload_current_scene.call_deferred()
		body.die()
	if (body.is_in_group("Draggable") or body is RigidBody2D) and body.has_node("%DraggableComponent"):
		print_debug("Box touched killbox")
		body.reset_position()
		#var drag_comp = body.get_node("%DraggableComponent")
		#drag_comp.reset_position()
