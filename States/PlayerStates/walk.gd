class_name walk_state
extends State

var Player : CharacterBody3D
var Toggle : Node
var key_timer : Timer
var Controller : Node

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Player.SPEED = 2.0
	Toggle = get_tree().get_first_node_in_group("toggle")
	key_timer = get_tree().get_first_node_in_group("timer2")
	Controller = get_tree().get_first_node_in_group("controller")
 
func Exit():
	pass

func Update(_delta: float):
	if Toggle.toggle_run == true:
		Transitioned.emit(self, "Run")
	elif Input.is_action_pressed("Sprint"):
		Transitioned.emit(self, "Sprint")
	elif Input.is_action_just_pressed("Jump"):
		Transitioned.emit(self, "Jump")
	if !Player.is_on_floor():
		Transitioned.emit(self, "Falling")
	if Input.is_action_just_pressed("Dodge") and Player.move_dir and key_timer.is_stopped():
		Transitioned.emit(self, "Dodge")


func Physics_Update(delta):
	if Player.move_dir:
		Player.SPEED = Player.SPEED
		Player.velocity.x = -Player.move_dir.x * Player.SPEED
		Player.velocity.z = -Player.move_dir.z * Player.SPEED
	elif !Player.move_dir:
		Transitioned.emit(self, "Idle")
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
		#velocity.z = move_toward(velocity.z, 0, SPEED)
