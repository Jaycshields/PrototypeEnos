class_name dodge_state
extends State

var dodge_timer : Timer
var Player : CharacterBody3D
var Controller : Node

var dodge_speed = 1

func Enter():
	dodge_timer = get_tree().get_first_node_in_group("timer_dodge")
	dodge_timer.start()
	Player = get_tree().get_first_node_in_group("Player")
	Controller = get_tree().get_first_node_in_group("controller")
 
func Exit():
	pass

func Update(delta: float):
	if dodge_timer.is_stopped():
		Transitioned.emit(self, "Idle")
	if Input.is_action_just_pressed("Jump") and Player.Jump_Max > Player.Jump_count:
		Transitioned.emit(self, "Jump")
	print("dodge")


func Physics_Update(delta):
	Player.SPEED = Player.SPEED * dodge_speed
	Player.velocity.x -= Player.move_dir.x * Player.SPEED
	Player.velocity.z -= Player.move_dir.z * Player.SPEED
