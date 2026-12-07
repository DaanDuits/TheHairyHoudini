extends ColorRect

enum TransitionType {IN = -1, OUT = 1}

signal transition_finished(type: TransitionType)

@export var speed: float = 4.0

var isTransitioning: bool = false
var direction: TransitionType = TransitionType.IN

var current_radius: float 

func _process(delta: float) -> void:
	current_radius = material.get_shader_parameter("vignette_radius")
	if isTransitioning:
		_fade(delta)

func _fade(delta: float) -> void:
	var clamped = clamp( current_radius + (speed * delta) * direction, 0.0, 2.0)
	material.set_shader_parameter("vignette_radius", clamped)
	if  material.get_shader_parameter("vignette_radius") == 0.0:
		transition_finished.emit(TransitionType.IN)
		direction = TransitionType.OUT
	elif material.get_shader_parameter("vignette_radius") == 2.0:
		transition_finished.emit(TransitionType.OUT)
		isTransitioning = false

func _on_player_trigger_entered() -> void:
	isTransitioning = true
	direction = TransitionType.IN
