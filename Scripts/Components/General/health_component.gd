class_name HealthComponent extends Node

signal health_changed(current: float, max: float)
signal died
signal damage_received(amount: float)

@export var max_health := 100.0
@export_range(0.0, 1.0, 0.05) var damage_reduction := 0.0
var current_health := 0.0

func _ready() -> void:
	current_health = max_health
	_emit()

func damage(amount: float) -> void:
	if amount <= 0.0 or current_health <= 0.0:
		return

	var applied_damage := amount * (1.0 - clampf(damage_reduction, 0.0, 1.0))
	current_health = clamp(current_health - applied_damage, 0.0, max_health)
	_emit()
	damage_received.emit(amount)
	if current_health == 0.0:
		died.emit()

func heal(amount: float) -> float:
	if amount <= 0.0 or current_health <= 0.0:
		return 0.0

	var previous_health := current_health
	current_health = clamp(current_health + amount, 0.0, max_health)
	if current_health != previous_health:
		_emit()
	return current_health - previous_health

func _emit() -> void:
	health_changed.emit(current_health, max_health)
	print("HP: %d / %d" % [current_health,max_health])
