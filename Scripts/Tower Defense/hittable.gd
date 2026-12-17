class_name Hittable extends Resource

signal on_health_reach_zero
signal on_health_changed(float)
@export var base_defense: float = 1.0:
	set(value):
		base_defense = value
		defense = value
var defense: float = 1.0
@export var base_health: float = 1.0:
	set(value):
		base_health = value
		health = value
var health: float = 1.0

static func create(in_health: float, in_defense: float) -> Hittable:
	var res := Hittable.new()
	res.base_health = in_health
	res.health = in_health
	res.base_defense = in_defense
	res.defense = in_defense
	return res

func add_health(value: float) -> void:
	if value < 0.0:
		value *= 2.0 - defense
	set_health(health + value)

func set_health(value: float) -> void:
	if value != health:
		on_health_changed.emit(value)
	health = value
	if health <= 0.0:
		on_health_reach_zero.emit()
