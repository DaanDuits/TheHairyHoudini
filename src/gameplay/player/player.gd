extends CharacterBody2D

@export var speed = 250
@export var resetPoint: Node

signal trigger_entered

func get_input():
	var input_direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_direction * speed
	
func _physics_process(_delta: float) -> void:
	get_input()
	move_and_slide()

func _on_trigger_right_body_entered(_body: Node2D) -> void:
	if _body == self:
		trigger_entered.emit()

func _on_color_rect_transition_finished(type: int) -> void:
	if type == -1:
		position = resetPoint.position
