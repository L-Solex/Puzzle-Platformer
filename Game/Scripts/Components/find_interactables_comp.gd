class_name find_interactables_comp extends Node2D

@export var player: CharacterBody2D
@export var find_interactables_area: Area2D

var interactables: Array[Node2D] = []
var drag_comp_node: Node2D

signal no_longer_interactable

func _ready() -> void:
	no_longer_interactable.connect(cannot_be_interacted_with)
	pass

#func _process(_delta: float) -> void:
	#for obj in interactables:
		#if is_instance_of(obj, DraggableComponent):
			#obj.interactable = true
			
func _physics_process(_delta: float) -> void:
	if drag_comp_node != null:
		if drag_comp_node.interactable == false:
			no_longer_interactable.emit()

func _on_interactive_area_body_entered(body: Node2D) -> void:
	#drag_comp_node = get_component(body)
	
	if body.is_in_group("Draggable"):
		#print_debug(body.name)
		interactables.append(body)
		print_debug(interactables)
		
		for node in interactables:
			drag_comp_node = get_component(node)
			drag_comp_node.interactable = true


func _on_interactive_area_body_exited(body: Node2D) -> void:
	#drag_comp_node = get_component(body)
	
	if !Input.is_action_pressed("left_click"): #or drag_comp_node.parent_node in interactables:
		drag_comp_node.interactable = false
	
	if body.is_in_group("Draggable"):
		interactables.erase(body)
		print_debug(interactables)
		#drag_comp_node.interactable = false
	
	#if drag_comp_node.parent_node in interactables:
		#drag_comp_node.interactable = true
		#return

func get_component(body: Node2D) -> Node:
	var drag_component_node: Node
	for child in body.get_children():
		for grandchild in child.get_children():
			if grandchild is DraggableComponent:
				drag_component_node = grandchild
	
	return drag_component_node

func cannot_be_interacted_with() -> void:
	print_debug("This object cannot be interacted with anymore.")
