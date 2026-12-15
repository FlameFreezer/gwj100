class_name Hittable extends Resource

signal on_health_reach_zero
signal on_health_changed(float)
@export var base_defense: float = 1.0
var defense: float = base_defense
@export var health: float

func add_health(value: float) -> void:
	if value < 0.0:
		value *= defense
	set_health(health + value)

func set_health(value: float) -> void:
	if value != health:
		on_health_changed.emit(value)
	health = value
	if health <= 0.0:
		on_health_reach_zero.emit()
