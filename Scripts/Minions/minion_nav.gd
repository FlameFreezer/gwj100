class_name Minion extends CharacterBody3D

@export var base_speed: float
@export var base_health: float
@export var damage: float

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@onready var healthbar: HealthBar3D = $HealthBar
var health: float:
	set(value):
		health = value
		healthbar.health = value
		healthbar.visible = health != base_health
		if health <= 0.0:
			queue_free()
@onready var speed: float = base_speed
var goal_node: Area3D
static var scene: PackedScene = preload("res://Scenes/Minions/test_minion.tscn")

static func create(in_goal_node: Area3D, in_speed: float, in_health: float, in_damage: float) -> Minion:
	var minion: Minion = scene.instantiate()
	minion.base_speed = in_speed
	minion.base_health = in_health
	minion.goal_node = in_goal_node
	minion.damage = in_damage
	minion.set_collision_layer_value(4, true)
	# Minions cannot collide with each other
	#minion.set_collision_layer_value(1, false)
	return minion

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nav_agent.target_position = goal_node.global_position
	healthbar.max_health = base_health
	health = base_health
	
func _physics_process(_delta: float) -> void:
	var next_path_pos: Vector3 = nav_agent.get_next_path_position()
	
	velocity = global_position.direction_to(next_path_pos) * speed
	move_and_slide()

func _on_navigation_agent_3d_target_reached() -> void:
	#print("Reached target")
	set_physics_process(false)
