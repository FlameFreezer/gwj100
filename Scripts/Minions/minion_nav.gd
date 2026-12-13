extends CharacterBody3D

@export var node_target_pos: Node3D
@export var speed: float
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nav_agent.target_position = node_target_pos.global_position
	
func _physics_process(_delta: float) -> void:
	var next_path_pos: Vector3 = nav_agent.get_next_path_position()
	
	velocity = global_position.direction_to(next_path_pos) * speed
	
	move_and_slide()

func _on_navigation_agent_3d_target_reached() -> void:
	print("Reached target")
	set_physics_process(false)

func _on_goal_body_entered(_body: Node3D) -> void:
	print("Entered goal")
