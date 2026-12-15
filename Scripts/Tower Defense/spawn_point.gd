class_name SpawnPoint extends Area3D

@export var path_goal: Area3D
@export var sprite_unselected: Texture2D
@export var sprite_selected: Texture2D
@export var sprite_hovered: Texture2D
var is_selected: bool

static var test_minion_values: MinionValues = preload("res://Assets/Resources/test_minion.tres")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert($".." is Spawner, "Spawn Point node's parent should be a Spawner!")
	var spawner: Spawner = $".."
	spawner.spawn_point_selected.connect(_on_spawn_point_selected)
	assert(path_goal != null, "Spawn Point not given a path goal node!")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func spawn_minion() -> Minion:
	var minion: Minion = Minion.create(path_goal, test_minion_values)
	add_child(minion)
	return minion
	
func _on_mouse_enter() -> void:
	if not is_selected:
		$Sprite3D.texture = sprite_hovered

func _on_mouse_exit() -> void:
	if not is_selected:
		$Sprite3D.texture = sprite_unselected

func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event.is_action_pressed("select_spawn_point"):
		var spawner: Spawner = $".."
		if spawner.current_spawn_point != self:
			spawner.current_spawn_point = self

func _on_spawn_point_selected(spawnpoint: SpawnPoint) -> void:
	if spawnpoint != self:
		$Sprite3D.texture = sprite_unselected
		is_selected = false
	else:
		$Sprite3D.texture = sprite_selected
		is_selected = true
