class_name SpawnPoint extends Area3D

@export var path_goal: Area3D
@export var sprite_unselected: Texture2D
@export var sprite_selected: Texture2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert($".." is Spawner)
	$"..".spawn_point_selected.connect(_on_spawn_point_selected)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func spawn_minion() -> void:
	var minion: Minion = Minion.create(path_goal, 10)
	add_child(minion)
	
func _on_mouse_enter() -> void:
	#print("Mouse enter")
	pass

func _on_mouse_exit() -> void:
	#print("Mouse exit")
	pass

func _on_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_pressed("select_spawn_point"):
		var spawner: Spawner = $".."
		if spawner.current_spawn_point != self:
			spawner.current_spawn_point = self

func _on_spawn_point_selected(spawnpoint: SpawnPoint) -> void:
	if spawnpoint != self:
		$Sprite3D.texture = sprite_unselected
	else:
		$Sprite3D.texture = sprite_selected
