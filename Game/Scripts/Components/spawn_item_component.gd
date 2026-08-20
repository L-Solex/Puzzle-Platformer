class_name spawn_item_component extends Node2D

@export var root: Node2D
@export var spawn_marker: Marker2D
@export var item_scene: PackedScene
@export var sprite_component: item_sprite_component

var can_spawn: bool = true

func _on_activate_item_scene_box_area_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D and can_spawn == true:
		var item = item_scene.instantiate()
		get_tree().current_scene.add_child.call_deferred(item)
		item.global_position = spawn_marker.global_position
		sprite_component.set_sprite()
		can_spawn = false
		print_debug("Running body entered")
