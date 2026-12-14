class_name Hittable extends Resource

signal on_health_reach_zero
signal on_health_changed(float)
@export var base_defense: float = 1.0
var defense: float = base_defense
@export var health: float:
	set(value):
		var diff := value - health
		if diff < 0.0:
			diff *= defense
			value = health + diff
		if health != value:
			on_health_changed.emit(value)
		health = value
		if health <= 0.0:
			on_health_reach_zero.emit()
