class_name Player extends CharacterBody3D

@onready var input_component: InputComponent = %InputComponent
@onready var movement_component: MovementComponent = %MovementComponent
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var health_component: HealthComponent = %HealthComponent

func _ready() -> void:
	add_to_group("player")
	animation_player.play("idle")

func _physics_process(delta: float) -> void:
	input_component.update()
	
	# MOVEMENT COMPONENT
	movement_component.direction = input_component.move_dir
	movement_component.wants_jump = input_component.jump_pressed
	movement_component.wants_run = input_component.run_pressed
	movement_component.tick(delta)
	_update_movement_animation()

func _update_movement_animation() -> void:
	var animation_name := "walk" if not movement_component.direction.is_zero_approx() else "idle"
	if animation_player.current_animation != animation_name:
		animation_player.play(animation_name)
