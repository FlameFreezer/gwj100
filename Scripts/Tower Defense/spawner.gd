class_name Spawner extends Node

signal spawn_point_selected(spawnpoint: SpawnPoint)
signal minion_spawned(minion: Minion)
signal minion_recharge_timer_changed(type: Minion.Type, value: float)

@export var current_spawn_point: SpawnPoint:
	set(value):
		current_spawn_point = value
		spawn_point_selected.emit(value)

var minion_recharge_timers: Dictionary[Minion.Type, float]

func spawn_minion(type: Minion.Type) -> void:
	var minion: Minion = current_spawn_point.spawn_minion(type)
	minion_recharge_timers[type] = Minion.type_to_data[type].recharge_time
	minion_spawned.emit(minion)

func _ready() -> void:
	current_spawn_point = current_spawn_point
	for type: Minion.Type in Minion.Type.values():
		minion_recharge_timers.get_or_add(type, 0.0)

func _process(delta: float) -> void:
	for type: Minion.Type in Minion.Type.values():
		var old_val: float = minion_recharge_timers[type]
		minion_recharge_timers[type] = move_toward(minion_recharge_timers[type], 0.0, delta)
		if old_val != minion_recharge_timers[type]:
			minion_recharge_timer_changed.emit(type, minion_recharge_timers[type])
