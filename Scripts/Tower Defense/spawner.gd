class_name Spawner extends Node

signal spawn_point_selected(spawnpoint: SpawnPoint)
signal minion_spawned(minion: Minion)

@export var current_spawn_point: SpawnPoint:
	set(value):
		current_spawn_point = value
		spawn_point_selected.emit(value)

func spawn_minion() -> void:
	var minion: Minion = current_spawn_point.spawn_minion()
	minion_spawned.emit(minion)

func _ready() -> void:
	current_spawn_point = current_spawn_point
