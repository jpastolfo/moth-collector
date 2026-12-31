class_name MovementComponent extends Node

@export var body: CharacterBody3D
@export var sprite: Sprite3D
@export var walk_speed := 5.0
@export var run_multiplier := 1.5
@export var jump_velocity := 12.0
@export var gravity_multiplier:= 3.0

var direction: Vector2 = Vector2.ZERO
var wants_jump := false
var wants_run := false

func tick(delta: float) -> void:
	if body == null:
		return
	
	# Top Down Movement
	var speed = walk_speed
	if wants_run:
		speed *= run_multiplier
	body.velocity.x = direction.x * speed
	body.velocity.z = direction.y * speed
	body.velocity.normalized()
	
	# Gravity
	if not body.is_on_floor():
		body.velocity += body.get_gravity() * delta * gravity_multiplier
	
	# Jump
	if wants_jump and body.is_on_floor():
		body.velocity.y = jump_velocity
	wants_jump = false
	
	body.move_and_slide()
