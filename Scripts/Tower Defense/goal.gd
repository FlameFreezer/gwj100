extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_goal_reached(body: Node3D) -> void:
	assert(body is Minion)
	var minion: Minion = body
	print("goal reached")
	await get_tree().create_timer(0.5).timeout
	print("attack!")
	minion.queue_free()
