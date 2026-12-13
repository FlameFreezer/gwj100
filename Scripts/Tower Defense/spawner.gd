class_name Spawner extends Node

@export var current_spawn_point: SpawnPoint

func spawn_minion() -> void:
	current_spawn_point.spawn_minion()
