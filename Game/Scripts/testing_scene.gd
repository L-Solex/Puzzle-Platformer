extends Node2D


func _on_kill_box_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		get_tree().reload_current_scene.call_deferred()
