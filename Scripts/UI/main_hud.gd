class_name MainHud extends VBoxContainer

@export var money_display: Label
@export var ability_progress_bars: Array[ProgressBar]
@export var minion_progress_bars: Dictionary[Minion.Type, ProgressBar]
@export var minion_selection_highlights: Dictionary[Minion.Type, ColorRect]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for type: Minion.Type in minion_progress_bars:
		minion_progress_bars[type].max_value = Minion.type_to_data[type].recharge_time


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
