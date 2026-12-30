extends Node

var level_completion_check: Dictionary[int, bool] = {
	1: true,
	2: false,
	3: false,
	4: false
}

func complete_level(level: int) -> void:
	level_completion_check.set(level, true)
	check_level_availability()

# TODO: CHECK IF THIS IS CORRECT
func check_level_availability() -> void:
	for level in range(1, level_completion_check.size()):
		if level_completion_check.get(level) == true:
			pass
	pass
