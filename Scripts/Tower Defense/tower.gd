@tool
extends Node3D

enum Targeting {ROBOTS, CYBORGS}
static var targetings: Dictionary[Targeting, Callable] = {
	Targeting.ROBOTS: func(a: Minion, b: Minion) -> bool:
		if a.type == Minion.Type.STEEL_SHELL or b.type == Minion.Type.STEEL_SHELL:
			return _steel_shell_check(a, b)
		return _check_with_priority(a, b, Minion.Type.ROBOT),
	
	Targeting.CYBORGS: func(a: Minion, b: Minion) -> bool:
		if a is SteelShell or b is SteelShell:
			return _steel_shell_check(a, b)
		return _check_with_priority(a, b, Minion.Type.CYBORG),
}

static func _check_with_priority(a: Minion, b: Minion, type: Minion.Type) -> bool:
	if not (a.type == type or b.type == type):
		return a.get_remaining_path_distance() < b.get_remaining_path_distance()
	if a.type == type and b.type == type:
		#return a.hittable.health < b.hittable.health
		return a.get_remaining_path_distance() < b.get_remaining_path_distance()
	return a.type == type

static func _steel_shell_check(a: Minion, b: Minion) -> bool:
	if b.type != Minion.Type.STEEL_SHELL:
		return true
	if a.type != Minion.Type.STEEL_SHELL:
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
var current_target: Minion = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	range_area.radius = targeting_range

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not Engine.is_editor_hint():
		if time_since_last_attack < attack_cooldown:
			time_since_last_attack += delta
		elif current_target:
			current_target.hittable.add_health(-damage)
			time_since_last_attack = 0.0

func _on_range_body_entered(body: Node3D) -> void:
	assert(body is Minion)
	bodies_in_range.get_or_add(body, null)
	if check_potential_target(body):
		current_target = body

func _on_range_body_exited(body: Node3D) -> void:
	assert(body is Minion)
	bodies_in_range.erase(body)
	if body == current_target:
		current_target = pick_new_target()

func check_potential_target(potential_target: Minion) -> bool:
	if not current_target:
		return true
	else:
		return targetings[targeting_type].call(potential_target, current_target)

func pick_new_target() -> Minion:
	var minions_in_range := bodies_in_range.keys()
	minions_in_range.sort_custom(targetings[targeting_type])
	return minions_in_range.front()
