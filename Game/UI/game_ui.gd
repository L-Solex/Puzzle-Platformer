extends Control

@export var lives_count_icon: TextureRect
@export var player: CharacterBody2D

const hud_lives_icons: Dictionary[int, CompressedTexture2D] = {
	0: preload("uid://b4qe0nm1i53dt"),
	1: preload("uid://cuuoa8qxh6lss"),
	2: preload("uid://4bj24567ejlg"),
	3: preload("uid://dq6llmmni3n5w")
}

const heart_icons: Dictionary[int, CompressedTexture2D] = {
	0: preload("uid://rehqgffp1j8q"),
	1: preload("uid://sw7ir1eu3044")
}

func _ready() -> void:
	lives_count_icon.texture = hud_lives_icons[GlobalSignals.player_health]
	player.change_player_lives.connect(change_lives_icon)

func change_lives_icon(lives_amt: int) -> void:
	if lives_amt < 0:
		# TODO: HAVE IT SO THAT IT PLAYS THE GAME OVER SCREEN
		return
	lives_count_icon.texture = hud_lives_icons[lives_amt]
	pass
