extends Node3D

var bodies_in_range: Dictionary
static var targetings: Dictionary = {
	# Target first enemy
	0: func(_a: Node3D, _b: Node3D) -> bool:
		return false,
	# Target lowest health
	1: func(a: Minion, b: Minion) -> bool:
		if a.health < b.health:
			return true
		else:
			return false,
	# Target greatest health
	2: func(a: Minion, b: Minion) -> bool:
		if a.health > b.health:
			return true
		else:
			return false
}
@export var damage: float
@export var attack_cooldown: float
@export var targeting_type: int
@onready var time_since_last_attack: float = attack_cooldown

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if time_since_last_attack < attack_cooldown:
		time_since_last_attack += delta
	elif bodies_in_range.size() > 0:
		var keys: Array = bodies_in_range.keys()
		keys.sort_custom(targetings[targeting_type])
		var target: Minion = keys.front()
		target.health -= damage
		time_since_last_attack = 0.0

func _on_range_body_entered(body: Node3D) -> void:
	assert(body is Minion)
	bodies_in_range.get_or_add(body, null)

func _on_range_body_exited(body: Node3D) -> void:
	assert(body is Minion)
	bodies_in_range.erase(body)
