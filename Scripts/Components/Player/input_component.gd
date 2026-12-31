class_name InputComponent extends Node

var move_dir: Vector2 = Vector2.ZERO
var run_pressed : bool = false
var jump_pressed : bool = false
var interact_pressed : bool = false
var toggle_light_pressed: bool = false
var toggle_aim_mode_pressed: bool = false
var open_inventory_pressed: bool = false
var craft_healing_pressed: bool = false
var craft_ammo_pressed: bool = false
var use_healing_pressed: bool = false
var fire_weapon_pressed: bool = false
var next_weapon_pressed: bool = false

func update() -> void:
	move_dir = Input.get_vector("move_left","move_right","move_up","move_down")
	run_pressed = Input.is_action_pressed("run")
	jump_pressed = Input.is_action_just_pressed("jump")
	interact_pressed = Input.is_action_just_pressed("interact")
	toggle_light_pressed = Input.is_action_just_pressed("toggle_light")
	toggle_aim_mode_pressed = Input.is_action_just_pressed("toggle_aim_mode")
	open_inventory_pressed = Input.is_action_just_pressed("open_inventory")
	craft_healing_pressed = Input.is_action_just_pressed("craft_healing")
	craft_ammo_pressed = Input.is_action_just_pressed("craft_ammo")
	use_healing_pressed = Input.is_action_just_pressed("use_healing")
	fire_weapon_pressed = Input.is_action_just_pressed("fire_weapon")
	next_weapon_pressed = Input.is_action_just_pressed("next_weapon")
	
