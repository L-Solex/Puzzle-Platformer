extends Node2D

func collect_coin(body: Node2D):
	if body is CharacterBody2D:
		GlobalSignals.increase_coin_count.emit()
		GlobalSignals.coin_counter += 1
		queue_free()
		print_debug("Coins: ", GlobalSignals.coin_counter)
