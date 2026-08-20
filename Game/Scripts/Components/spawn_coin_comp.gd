extends spawn_item_component

var can_spawn_coin: bool = true

func spawn_coin(body: Node2D):
	if body is CharacterBody2D and can_spawn_coin == true:
		var item = item_scene.instantiate()
		get_tree().current_scene.add_child.call_deferred(item)
		item.global_position = spawn_marker.global_position
		sprite_component.set_sprite()
		can_spawn_coin = false
		print_debug("Running spawn_coin()")
