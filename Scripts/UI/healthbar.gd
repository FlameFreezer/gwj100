class_name HealthBar extends Control

var health: float

var max_health: float:
	set(value):
		max_health = value
		progress_bar.max_value = value
@onready var label: Label = $Label
@onready var progress_bar: ProgressBar = $ProgressBar

func set_health(in_health: float) -> void:
	health = in_health
	label.text = "%.2f" % health
	progress_bar.value = health
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	progress_bar.min_value = 0.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
