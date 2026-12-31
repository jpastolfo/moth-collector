class_name CameraRoom extends Node3D

@export var allow_perpendicular_movement: bool = false
@export var active_camera_priority: int = 20
@export var inactive_camera_priority: int = 0

@onready var camera_trigger: Area3D = $CameraTrigger
@onready var path_pcam: PhantomCamera3D = $PhantomCamera3D

func _ready() -> void:
	path_pcam.set_priority(inactive_camera_priority)
	if not camera_trigger.body_entered.is_connected(_on_camera_trigger_body_entered):
		camera_trigger.body_entered.connect(_on_camera_trigger_body_entered)
	if not camera_trigger.body_exited.is_connected(_on_camera_trigger_body_exited):
		camera_trigger.body_exited.connect(_on_camera_trigger_body_exited)

func _on_camera_trigger_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		path_pcam.set_priority(active_camera_priority)

func _on_camera_trigger_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		path_pcam.set_priority(inactive_camera_priority)
