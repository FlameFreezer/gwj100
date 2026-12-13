class_name HealthBar3D extends Sprite3D

@onready var healthbar_ui: HealthBar = $SubViewport/HealthbarUI
var health: float:
	set(value):
		health = value
		healthbar_ui.health = value

var max_health: float:
	set(value):
		max_health = value
		healthbar_ui.max_health = value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
