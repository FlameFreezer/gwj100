class_name Minion extends CharacterBody3D

signal on_minion_death(minion: Minion)

enum Type { BASE, ROBOT, CYBORG, STEEL_SHELL }

static var type_to_data: Dictionary[Type, MinionData] = {
	Type.BASE: load("res://Assets/Resources/Minions/base_minion.res"),
	Type.ROBOT: load("res://Assets/Resources/Minions/robot.res"),
	Type.CYBORG: load("res://Assets/Resources/Minions/cyborg.res"),
	Type.STEEL_SHELL: load("res://Assets/Resources/Minions/steel_shell.res")
}

var base_speed: float
var damage: float
var hittable: Hittable
@export var nav_agent: NavigationAgent3D
@export var healthbar: HealthBar3D

@onready var speed: float = base_speed
var goal_node: Area3D
var type: Type

static func create(in_goal_node: Area3D, in_type: Minion.Type) -> Minion:
	var data: MinionData = type_to_data[in_type]
	var minion: Minion = data.scene.instantiate()
	minion.hittable = Hittable.create(data.health, data.defense)
	minion.goal_node = in_goal_node
	minion.damage = data.damage
	minion.base_speed = data.speed
	minion.type = in_type
	return minion

func attack(target: Hittable) -> void:
	await get_tree().create_timer(0.5).timeout
	target.add_health(-get_adjusted_damage())
	hittable.set_health(0.0)

func get_adjusted_damage() -> float:
	# Base curves effect of health percent on output damage
	# Higher base <=> higher minimum damage
	# Base == 2 <=> minimum damage == 0
	const BASE: float = 2.3
	# Overheal shouldn't provide damage bonus
	var health_percent: float = abs(min(hittable.health, hittable.base_health) / hittable.base_health)
	# BASE - 1.0 <=> f(1) == 1
	return damage * log(health_percent + BASE - 1.0) / log(BASE)
	
func on_death() -> void:
	on_minion_death.emit(self)
	queue_free()
	
func on_health_changed(value: float) -> void:
	healthbar.health = value
	healthbar.visible = value != healthbar.max_health

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nav_agent.target_position = goal_node.global_position
	healthbar.max_health = hittable.health
	healthbar.health = hittable.health
	healthbar.visible = false
	hittable.on_health_changed.connect(on_health_changed)
	hittable.on_health_reach_zero.connect(on_death)
	
func _physics_process(_delta: float) -> void:
	var next_path_pos: Vector3 = nav_agent.get_next_path_position()
	
	velocity = global_position.direction_to(next_path_pos) * speed
	
	move_and_slide()

func _on_navigation_agent_3d_target_reached() -> void:
	set_physics_process(false)
	
func get_remaining_path_distance() -> float:
	var path_points := nav_agent.get_current_navigation_path()
	var path_index := nav_agent.get_current_navigation_path_index()
	var distance: float = 0.0
	var d: Vector3 = path_points[path_index] - path_points[path_index-1]
	var t: float = (global_position - path_points[path_index-1]).length() / d.length()
	distance += (d * (1.0 - t)).length()
	for i: int in range(path_index+1, path_points.size()):
		distance += path_points[i-1].distance_to(path_points[i])
	return distance
