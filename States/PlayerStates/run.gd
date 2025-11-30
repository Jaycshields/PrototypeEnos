class_name run_state
extends State

var Player : CharacterBody3D
var Toggle : Node

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Player.SPEED = 5.0
	Toggle = get_tree().get_first_node_in_group("toggle")


func Update(_delta: float):
	if Toggle.toggle_run == false:
		Transitioned.emit(self, "Walk")
	elif Input.is_action_pressed("Sprint"):
		Transitioned.emit(self, "Sprint")
	elif Input.is_action_just_pressed("Jump"):
		Transitioned.emit(self, "Jump")
	if !Player.is_on_floor():
		Transitioned.emit(self, "Falling")


func Physics_Update(delta):
	if Player.direction:
		Player.velocity.x = Player.direction.x * Player.SPEED
		Player.velocity.z = Player.direction.z * Player.SPEED
	elif !Player.input_dir:
		Transitioned.emit(self, "Idle")
	
