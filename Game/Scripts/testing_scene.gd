extends Node2D

@export var coin_sfx: AudioStreamPlayer2D


func _ready() -> void:
	GlobalSignals.play_coin_sfx.connect(coin_sfx.play)

func _on_kill_box_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		get_tree().reload_current_scene.call_deferred()
