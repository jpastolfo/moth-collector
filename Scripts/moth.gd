class_name Moth extends RigidBody3D

@export var flap_force: float = -350.0 # Negative is up in 2D
@export var air_drag: float = 3.0      # Acts as air resistance to stabilize flight
@export var fall_threshold: float = 80.0   # Downward speed (positive Y) that triggers a flap
@export var hover_margin: float = 1
@onready var anim_player: AnimationPlayer = $AnimationPlayer

var target_y : float

func _ready() -> void:
	lock_rotation = true
	linear_damp = air_drag
	target_y = position.y

func flap() -> void:
	apply_central_impulse(Vector3(0.0, flap_force, 0.0))

func _physics_process(_delta: float) -> void:
	print(position.y)
	var is_falling_fast = linear_velocity.y < -fall_threshold
	var is_below_target = position.y < (target_y - hover_margin)
	
	if is_falling_fast and is_below_target:
		if not anim_player.is_playing():
			anim_player.play("fly")
