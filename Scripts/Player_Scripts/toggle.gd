class_name toggle
extends Node


var toggle_run : bool = false

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ToggleRun"):
		toggle_run = !toggle_run
