extends Area3D

@export var base_health: float
var health: float:
	set(value):
		health = value
		healthbar.health = health
@onready var healthbar: HealthBar3D = $HealthBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	healthbar.max_health = base_health
	health = base_health

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_goal_reached(body: Node3D) -> void:
	assert(body is Minion)
	await get_tree().create_timer(0.5).timeout
	var minion: Minion = body as Minion
	health -= minion.damage * minion.health / minion.base_health
	minion.queue_free()
