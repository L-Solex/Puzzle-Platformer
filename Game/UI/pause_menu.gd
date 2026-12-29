extends Control

signal unpause

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	visible = false

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_return_menu_pressed() -> void:
	SceneManager.change_scene("MainMenu")

func _on_resume_pressed() -> void:
	unpause.emit()
