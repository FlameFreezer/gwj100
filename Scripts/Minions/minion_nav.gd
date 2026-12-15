class_name Minion extends CharacterBody3D

@export var base_speed: float
@export var damage: float
@export var hittable: Hittable

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@onready var healthbar: HealthBar3D = $HealthBar
@onready var speed: float = base_speed
var goal_node: Area3D
static var scene: PackedScene = preload("res://Scenes/Minions/test_minion.tscn")

static func create(in_goal_node: Area3D, values: MinionValues) -> Minion:
	var minion: Minion = scene.instantiate()
	minion.base_speed = values.speed
	minion.hittable.health = values.health
	minion.damage = values.damage
	minion.goal_node = in_goal_node
	# Allow them to collide with the goal
	minion.set_collision_layer_value(4, true)
	# Allow them to be hit by the player's abilities
	minion.set_collision_layer_value(5, true)
	# Allow them to be targeted by towers
	minion.set_collision_layer_value(6, true)
	# Minions cannot collide with each other
	minion.set_collision_layer_value(1, false)
	return minion

func attack(target: Hittable) -> void:
	await get_tree().create_timer(0.5).timeout
	target.health -= damage
	queue_free()
	
func on_death() -> void:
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
	#print("Reached target")
	set_physics_process(false)
