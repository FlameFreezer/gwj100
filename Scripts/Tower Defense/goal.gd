extends Area3D

@export var health: float
@onready var healthbar: HealthBar3D = $HealthBar

func set_health(value: float) -> void:
	health = value
	healthbar.health = health

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	healthbar.health = health
	healthbar.max_health = health

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#healthbar.set_health(health)
	pass

func _on_goal_reached(body: Node3D) -> void:
	assert(body is Minion)
	await get_tree().create_timer(0.5).timeout
	body.queue_free()
	set_health(health - 5)
