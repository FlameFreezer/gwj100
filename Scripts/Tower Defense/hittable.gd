class_name Hittable extends Resource

signal on_health_reach_zero
signal on_health_changed(float)

@export var health: float:
	set(value):
		if health != value:
			on_health_changed.emit(value)
		health = value
		if health <= 0.0:
			on_health_reach_zero.emit()
