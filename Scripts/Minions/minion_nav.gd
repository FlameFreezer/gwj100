class_name Minion extends CharacterBody3D

@export var speed: float

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
var goal_node: Area3D
static var scene: PackedScene = preload("res://Scenes/Minions/test_minion.tscn")

static func create(in_goal_node: Area3D, in_speed: float) -> Minion:
	var minion: Minion = scene.instantiate()
	minion.speed = in_speed
	minion.goal_node = in_goal_node
	minion.set_collision_layer_value(4, true)
	minion.set_collision_layer_value(1, false)
	return minion

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nav_agent.target_position = goal_node.global_position
	
func _physics_process(_delta: float) -> void:
	var next_path_pos: Vector3 = nav_agent.get_next_path_position()
	
	velocity = global_position.direction_to(next_path_pos) * speed
	
	move_and_slide()

func _on_navigation_agent_3d_target_reached() -> void:
	#print("Reached target")
	set_physics_process(false)
