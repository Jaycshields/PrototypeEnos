class_name double_tap
extends Node

var player : CharacterBody3D

var timer : Timer

var press_count : int = 0
var max_press : int = 2



func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player")
	timer = get_tree().get_first_node_in_group("timer2")
	

#func input_key():
	#if Input.is_action_just_pressed("Left"):
		#press_count += 1
	#if Input.is_action_just_pressed("Right"):
		#press_count += 1
	#if Input.is_action_just_pressed("Forward"):
		#press_count += 1
	#if Input.is_action_just_pressed("Back"):
		#press_count += 1

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Dodge") and timer.is_stopped():
		timer.start()
	#print(press_count)
	#if press_count >= max_press and timer.is_stopped():
		#timer.start()
	#if press_count > max_press:
		#press_count = 0
	#input_key()
