extends Control

@export var lives_count_icon: TextureRect
@export var player: CharacterBody2D
@export var health_icons: Array[TextureRect]
@onready var keys_container: HBoxContainer = %KeysContainer

const hud_lives_icons: Dictionary[int, CompressedTexture2D] = {
	0: preload("uid://b4qe0nm1i53dt"),
	1: preload("uid://cuuoa8qxh6lss"),
	2: preload("uid://4bj24567ejlg"),
	3: preload("uid://dq6llmmni3n5w")
}

const heart_icons: Dictionary[String, CompressedTexture2D] = {
	"FullHeart": preload("uid://rehqgffp1j8q"),
	"EmptyHeart": preload("uid://sw7ir1eu3044")
}

const key_icons: Dictionary[String, CompressedTexture2D] = {
	"Red": preload("uid://b75j72ptuedgy"),
	"Blue": preload("uid://bujhp8a30223l"),
	"Green": preload("uid://dssublkt4wpx5"),
	"Yellow": preload("uid://cktq8oj3hm7e4")
}

func _ready() -> void:
	lives_count_icon.texture = hud_lives_icons[GlobalSignals.player_lives]
	player.change_player_lives.connect(change_lives_icon)
	player.change_player_health.connect(change_health_icons)
	GlobalSignals.update_inventory_ui.connect(update_inventory_ui)
	GlobalSignals.remove_key_ui.connect(remove_key_ui)
	
	# Ensures all hearts are full to start
	for icon in health_icons:
		icon.texture = heart_icons["FullHeart"]

func change_lives_icon(lives_amt: int) -> void:
	if lives_amt < 0:
		# TODO: HAVE IT SO THAT IT PLAYS THE GAME OVER SCREEN
		return
	lives_count_icon.texture = hud_lives_icons[lives_amt]
	pass

func change_health_icons(health_amt: int) -> void:
	# NOTE: Might not work if health is changed from max 3 OR increasing health
	match health_amt:
		0, 3:
			# Sets all icons to be full hearts 
			for icon in health_icons:
				icon.texture = heart_icons["FullHeart"]
		2:
			health_icons[health_amt].texture = heart_icons["EmptyHeart"]
		1:
			health_icons[health_amt].texture = heart_icons["EmptyHeart"]
	pass

func update_inventory_ui(color_name: String) -> void:
	var key_icon = TextureRect.new()
	#key_icon.texture = key_icons[color_name]
	key_icon.texture = key_icons.get(color_name)
	key_icon.name = color_name + "Key"
	keys_container.add_child(key_icon)
	pass
	
func remove_key_ui(color_name: String) -> void:
	if keys_container.has_node(color_name + "Key"):
		keys_container.remove_child(keys_container.get_node(color_name + "Key"))
	pass
