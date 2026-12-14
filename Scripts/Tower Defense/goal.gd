extends Area3D

@export var hittable: Hittable
@onready var healthbar: HealthBar3D = $HealthBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	healthbar.max_health = hittable.health
	healthbar.health = hittable.health
	hittable.on_health_changed.connect(func(value: float):
		healthbar.health = value
	)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_goal_reached(body: Node3D) -> void:
	assert(body is Minion)
	await get_tree().create_timer(0.5).timeout
	var minion: Minion = body as Minion
	hittable.health -= minion.damage
	minion.on_death()
