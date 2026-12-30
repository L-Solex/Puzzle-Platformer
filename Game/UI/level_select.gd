extends Control

@export var level_buttons: Array[Button]

func _ready() -> void:
	check_level_availability()

func check_level_availability() -> void:
	for level in LevelManager.level_completion_check:
		if LevelManager.level_completion_check.get(level) == true:
			level_buttons[level - 1].disabled = false
			level_buttons[level - 1].visible = true
		else:
			level_buttons[level - 1].disabled = true
			level_buttons[level - 1].visible = false

func level_one() -> void:
	SceneManager.change_scene("TestScene")
	#SceneManager.change_scene(SceneManager.scenes.get("Level1"))
	pass

func level_two() -> void:
	pass
	
func level_three() -> void:
	pass
	
func level_four() -> void:
	pass
