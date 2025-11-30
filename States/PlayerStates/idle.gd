class_name idle_state
extends State

var Player : CharacterBody3D
var Toggle : Node

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Toggle = get_tree().get_first_node_in_group("toggle")
 
func Exit():
	pass

func Update(delta: float):
	if Player.input_dir and Toggle.toggle_run == false:
		Transitioned.emit(self, "Walk")
	if Player.input_dir and Toggle.toggle_run == true:
		Transitioned.emit(self, "Run")
	elif Input.is_action_pressed("Sprint"):
		Transitioned.emit(self, "Sprint")
	elif Input.is_action_just_pressed("Jump"):
		Transitioned.emit(self, "Jump")
	if !Player.is_on_floor():
		Transitioned.emit(self, "Falling")


func Physics_Update(delta):
	Player.velocity.x = move_toward(Player.velocity.x, 0, Player.SPEED)
	Player.velocity.z = move_toward(Player.velocity.z, 0, Player.SPEED)
