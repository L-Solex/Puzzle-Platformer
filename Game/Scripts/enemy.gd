extends CharacterBody2D
@onready var turn_timer: Timer = %"Turn Timer"

var direction: int = 1
const SPEED: int = 100
const reverse: int = -1
var turnable: bool = true

signal kill

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta * 3
	
	var moving = direction * SPEED
	
	velocity.x = moving
	
	if is_on_wall() and turnable == true:
		direction *= reverse
		#print_debug("Enemy has touched the wall")
		turnable = false
		turn_timer.start()
	
	move_and_slide()


func _on_turn_timer_timeout() -> void:
	turnable = true


func _on_kill_area_body_entered(_body: Node2D) -> void:
	kill.emit()
