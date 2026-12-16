class_name Ability extends NamedResource
@export var duration: float
@export var cost: int

func generate_description() -> String:
	desc_header = "Cost: B%d\nDuration: %.1f Seconds" % [cost, duration]
	return super.generate_description()
