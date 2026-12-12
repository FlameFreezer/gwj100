extends CharacterBody3D

@export var node_target_pos: Node3D
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nav_agent.target_position = node_target_pos.global_position
	
func _physics_process(_delta: float) -> void:
	var next_path_pos: Vector3 = nav_agent.get_next_path_position()
	
	velocity = global_position.direction_to(next_path_pos) * 10.0
	
	move_and_slide()
