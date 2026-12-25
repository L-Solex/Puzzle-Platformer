extends Node2D

@export var coinSFX: AudioStreamPlayer2D

func _ready() -> void:
	visible = true

func collect_coin(body: Node2D):
	if body is CharacterBody2D and body.has_method("increase_coin_counter"):
		#GlobalSignals.increase_coin_count.emit()
		#GlobalSignals.play_coin_sfx.emit()
		#GlobalSignals.coin_counter += 1
		#visible = false
		#coinSFX.play()
		#coinSFX.finished.connect(queue_free)
		queue_free()
		body.increase_coin_counter()
		print_debug("Coins: ", body.inventory["coins"])
