extends NavigationAgent3D

@export var node_target_pos: Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	target_position = node_target_pos.global_position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
