class_name Spawner extends Node

signal spawn_point_selected(SpawnPoint)

@export var current_spawn_point: SpawnPoint:
	set(value):
		current_spawn_point = value
		spawn_point_selected.emit(value)

func spawn_minion() -> void:
	current_spawn_point.spawn_minion()

func _ready() -> void:
	current_spawn_point = current_spawn_point
