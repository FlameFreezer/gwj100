class_name HealthBar extends Control

@onready var progress_bar: ProgressBar = $ProgressBar
var health: float:
	set(value):
		progress_bar.value = value
	get:
		return progress_bar.value
var max_health: float:
	set(value):
		progress_bar.max_value = value
	get:
		return progress_bar.max_value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
