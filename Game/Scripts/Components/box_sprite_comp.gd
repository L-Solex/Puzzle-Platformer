extends item_sprite_component

func _ready() -> void:
	sprite.play("CoinInside")
	
func set_sprite():
	if sprite.animation == "CoinInside":
		sprite.play("EmptyBox")
	else:
		return
