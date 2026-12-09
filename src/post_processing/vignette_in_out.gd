extends ColorRect

enum FadeType {IN = -1, OUT = 1}

signal transition_finished(type: FadeType)

@export var speed: float = 4.0

var isFading: bool = false
var direction: FadeType = FadeType.IN

var current_radius: float 

func _process(delta: float) -> void:
	current_radius = material.get_shader_parameter("vignette_radius")
	if isFading:
		_fade(delta)

func _fade(delta: float) -> void:
	var clamped = clamp( current_radius + (speed * delta) * direction, 0.0, 2.0)
	material.set_shader_parameter("vignette_radius", clamped)
	if  material.get_shader_parameter("vignette_radius") == 0.0:
		transition_finished.emit(FadeType.IN)
		direction = FadeType.OUT
	elif material.get_shader_parameter("vignette_radius") == 2.0:
		transition_finished.emit(FadeType.OUT)
		isFading = false

func _on_player_trigger_entered() -> void:
	isFading = true
	direction = FadeType.IN
