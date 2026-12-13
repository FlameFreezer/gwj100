class_name SpawnPoint extends Node3D

@export var path_goal: Area3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func spawn_minion() -> void:
	var minion: Minion = Minion.create(path_goal, 10)
	
	add_child(minion)
