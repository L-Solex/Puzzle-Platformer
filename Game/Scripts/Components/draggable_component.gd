class_name DraggableComponent extends Node2D

@export var parent_node: Node2D
@export var texture: Array[Node2D]
@export var rotatable: bool = false
@export var rotation_speed: float = 3.0

@export var interactable: bool = true
var draggable: bool = false
var offset: Vector2
var spawn_position: Vector2

func _ready() -> void:
	spawn_position = parent_node.global_position

func _physics_process(_delta: float) -> void:
	if interactable == true and Input.is_action_pressed("left_click") and draggable == true:
		parent_node.position = get_global_mouse_position()# - offset
		parent_node.set_collision_layer_value(4, false)
		
		if rotatable == true:
			var rotation_dir: float = Input.get_axis("rotate_left", "interact")
			parent_node.angular_velocity = rotation_dir * rotation_speed
		#
		#if parent_node.has_node("ActivateSpringArea"):
		#	parent_node.get_node("ActivateSpringArea").set_collision_layer_value(4, false)
		#else:
		#	return

func reset_position() -> void:
	parent_node.global_position = spawn_position

func _on_box_mouse_entered() -> void:
	draggable = true
	offset = get_global_mouse_position() - parent_node.global_position
	for sprite in texture:
		sprite.self_modulate = Color(1.353, 1.353, 1.353)

# TODO: FIGURE OUT HOW TO PREVENT SPRING ACTIVATION AREA FROM WORKING WHILE BEING DRAGGED
func _on_box_mouse_exited() -> void:
	if Input.is_action_pressed("left_click"):
		draggable = true
		return
	draggable = false
	#interactable = false
	parent_node.set_collision_layer_value(4, true)
	for sprite in texture:
		sprite.self_modulate = Color(1.0, 1.0, 1.0)
	#	
	#if parent_node.has_node("ActivateSpringArea"):
	#	parent_node.get_node("ActivateSpringArea").set_collision_layer_value(4, true)
	#else:
	#	return
