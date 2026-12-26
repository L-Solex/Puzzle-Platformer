extends CharacterBody2D

@export var move_comp: movement_component
@export var sprite_component: sprite_comp
@export var dmg_sfx: AudioStreamPlayer
@export var death_sfx: AudioStreamPlayer

@export var player_health: int = 3
var can_take_dmg: bool = true
var spawn_position: Vector2
@export var player_lives: int = 3

var inventory: Dictionary[String, int] = {
	"coins": 0
}

signal change_player_lives(lives_count: int)
signal change_player_health(current_health: int)

func _ready() -> void:
	player_health = GlobalSignals.player_health
	spawn_position = global_position
	player_lives = GlobalSignals.player_lives
	#GlobalSignals.decrease_health.connect(dmg_sfx.play)
	pass

func _physics_process(delta: float) -> void:
	#input_dir = Input.get_vector("move_left", "move_right", "jump", "crouch").normalized()
	move_comp.detect_movement(delta)
	sprite_component.set_sprite()
	
	if not is_on_floor():
		velocity += get_gravity() * delta #* 3
	
	move_and_slide()

func die():
	print("The Player has died")
	death_sfx.play()
	#queue_free()
	#get_tree().reload_current_scene.call_deferred()
	global_position = spawn_position
	velocity = Vector2.ZERO
	player_health = GlobalSignals.player_health
	player_lives -= 1
	change_player_lives.emit(player_lives)
	
	if player_lives < 0:
		print_debug("Lost all lives")
		get_tree().reload_current_scene.call_deferred()

func take_damage(dmg_amt: int):
	player_health -= dmg_amt
	dmg_sfx.play()
	change_player_health.emit(player_health)
	if player_health <= 0:
		die()
		
func increase_coin_counter() -> void:
	inventory["coins"] += 1
	GlobalSignals.play_coin_sfx.emit()
	
func _on_death_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemy") and can_take_dmg == true:
		can_take_dmg = false
		take_damage(1)
		GlobalSignals.decrease_health.emit()


func _on_death_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("Enemy") and can_take_dmg == false:
		can_take_dmg = true
