extends CharacterBody2D

@export var move_comp: movement_component
@export var sprite_component: sprite_comp
@export var dmg_sfx: AudioStreamPlayer

var player_health: int
var can_take_dmg: bool = true
var spawn_position: Vector2

func _ready() -> void:
	player_health = GlobalSignals.player_health
	spawn_position = global_position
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
	#queue_free()
	#get_tree().reload_current_scene.call_deferred()
	global_position = spawn_position
	velocity = Vector2.ZERO
	player_health = GlobalSignals.player_health

func take_damage(dmg_amt: int):
	player_health -= dmg_amt
	dmg_sfx.play()
	if player_health <= 0:
		die()
	
func _on_death_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Enemy") and can_take_dmg == true:
		can_take_dmg = false
		take_damage(1)
		GlobalSignals.decrease_health.emit()


func _on_death_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("Enemy") and can_take_dmg == false:
		can_take_dmg = true
