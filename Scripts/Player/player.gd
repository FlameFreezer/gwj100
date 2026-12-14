extends CharacterBody3D

signal money_changed(int)

## How fast the player moves
@export var speed: float
## With the orthogonal camera, horizontal motion appears faster than vertical motion, so we multiply the horizontal component of velocity by this factor
@export var horizontal_speed_dampening_factor: float
@export var money: int:
	set(value):
		money = value
		money_changed.emit(value)

@export var spawner: Spawner

func _ready() -> void:
	money_changed.emit(money)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("spawn_minion") and money > 0:
		spawner.spawn_minion()
		money -= 1

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed * abs(cos(input_dir.angle()))
		if input_dir.y == 0.0:
			velocity.x *= horizontal_speed_dampening_factor
		velocity.z = direction.z * speed * abs(sin(input_dir.angle()))
	else:
		velocity.x = 0
		velocity.z = 0

	move_and_slide()
