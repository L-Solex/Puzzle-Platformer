class_name door_comp extends Node

@export var trigger_node: Node2D
@export var door_sprites: Array[AnimatedSprite2D]
@export var next_scene: PackedScene

var player_in_area: bool = false

func _ready() -> void:
	var nodes : Array[Node] = trigger_node.find_children("*", "button_activation_comp", true, false)
	
	if trigger_node == null:
		print_debug("DOOR ISN'T CONNECTED TO A TRIGGER FIX PLS")
		return
	
	for node in nodes:
		if node is button_activation_comp:
			node.button_activated.connect(unlock_door)
			node.button_deactivated.connect(lock_door)
		else:
			print_debug("THERE IS NO BUTTON ACTIVATION COMP")
			return
	
func unlock_door() -> void:
	for door_sprite in door_sprites:
		door_sprite.animation = "OpenDoor"
		# Play a sound that informs the player that the door opened
	pass
	
func lock_door() -> void:
	for door_sprite in door_sprites:
		door_sprite.animation = "ClosedDoor"
	pass
	
func enter_door() -> void:
	#if next_scene == null:
	#	print_debug("There isn't a scene to transition to.")
	
	for door_sprite in door_sprites:
		if door_sprite.animation == "ClosedDoor":
			# Play a sound that tells the player that the door cannot be entered?
			print_debug("Door cannot be entered!")
			return
		elif door_sprite.animation == "OpenDoor":
			# Transition to the next scene
			print_debug("Entered the next scene!")
			pass
	pass

func _unhandled_input(event: InputEvent) -> void:
	if player_in_area == true and event.is_action_pressed("interact"):
		enter_door()
	else:
		return

func _on_enter_door_area_body_entered(body: Node2D) -> void:
	#print_debug("Something has entered the door interact area!")
	if body is CharacterBody2D:
		player_in_area = true
	pass # Replace with function body.


func _on_enter_door_area_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_in_area = false
	pass # Replace with function body.
