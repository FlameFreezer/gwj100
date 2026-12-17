@tool
extends Node3D

enum Targeting {ROBOTS, CYBORGS}
static var targetings: Dictionary[Targeting, Callable] = {
	Targeting.ROBOTS: func(a: Minion, b: Minion) -> bool:
		if a is SteelShell or b is SteelShell:
			return _steel_shell_check(a, b)
		
		if a is Robot and b is not Robot:
			return true
		if a is not Robot and b is Robot:
			return false
		return a.hittable.health < b.hittable.health,
	
	Targeting.CYBORGS: func(a: Minion, b: Minion) -> bool:
		if a is SteelShell or b is SteelShell:
			return _steel_shell_check(a, b)
		
		if a is Cyborg and b is not Cyborg:
			return true
		if a is Cyborg and b is not Cyborg:
			return false
		return a.hittable.health < b.hittable.health,
}

static func _steel_shell_check(a: Minion, b: Minion) -> bool:
	if b is not SteelShell:
		return true
	if a is not SteelShell:
		return false
	else:
		return a.hittable.health < b.hittable.health

@export var damage: float
@export var attack_cooldown: float
@export var targeting_type: Targeting
@export var targeting_range: float:
	set(value):
		targeting_range = value
		if range_area:
			range_area.radius = targeting_range
@onready var time_since_last_attack: float = attack_cooldown
@onready var range_area: TargetingRange = $Range
var bodies_in_range: Dictionary[Minion, Object]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	range_area.radius = targeting_range

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not Engine.is_editor_hint():
		if time_since_last_attack < attack_cooldown:
			time_since_last_attack += delta
		elif bodies_in_range.size() > 0:
			var keys: Array[Minion] = bodies_in_range.keys()
			keys.sort_custom(targetings[targeting_type])
			var target: Minion = keys.front()
			target.hittable.add_health(-damage)
			time_since_last_attack = 0.0

func _on_range_body_entered(body: Node3D) -> void:
	assert(body is Minion)
	bodies_in_range.get_or_add(body, null)

func _on_range_body_exited(body: Node3D) -> void:
	assert(body is Minion)
	bodies_in_range.erase(body)
