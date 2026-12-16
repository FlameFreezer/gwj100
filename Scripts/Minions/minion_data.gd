class_name MinionData extends NamedResource

@export var scene: PackedScene
@export var cost: int
@export var recharge_time: float
@export var damage: float
@export var health: float
@export var defense: float
@export var speed: float

func generate_description() -> String:
	desc_header = "Cost: B%d\nRecharge: %.1f Seconds\nDamage: %.1f\nHealth: %.1f\nDefense: %.1f\nSpeed: %.1f" % [cost, recharge_time, damage, health, defense, speed]
	return super.generate_description()
