class_name idle_state
extends State

var Player : CharacterBody3D
var Toggle : Node
var key_timer : Timer
var Double_tap : Node

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Toggle = get_tree().get_first_node_in_group("toggle")
	key_timer = get_tree().get_first_node_in_group("timer2")
	Double_tap = get_tree().get_first_node_in_group("Double")
 
func dodge_dir():
	pass
	#if Input.is_action_just_pressed("Left") and key_timer.wait_time == 0:
		#key_timer.start()
	#if key_timer.wait_time > 0 and Input.is_action_just_pressed("Left"):
		#Transitioned.emit(self, "Dodge")
	#if Input.is_action_just_pressed("Right") and key_timer.wait_time == 0:
		#key_timer.start()
	#if key_timer.wait_time > 0 and Input.is_action_just_pressed("Right"):
		#Transitioned.emit(self, "Dodge")
	#if Input.is_action_just_pressed("Forward") and key_timer.wait_time == 0:
		#key_timer.start()
	#if key_timer.wait_time > 0 and Input.is_action_just_pressed("Forward"):
		#Transitioned.emit(self, "Dodge")
	#if Input.is_action_just_pressed("Back") and key_timer.wait_time == 0:
		#key_timer.start()
	#if key_timer.wait_time > 0 and Input.is_action_just_pressed("Back"):
		#Transitioned.emit(self, "Dodge")
	

func Exit():
	pass

func Update(delta: float):
	if Player.move_dir and Toggle.toggle_run == false:
		Transitioned.emit(self, "Walk")
	if Player.move_dir and Toggle.toggle_run == true:
		Transitioned.emit(self, "Run")
	elif Input.is_action_pressed("Sprint"):
		Transitioned.emit(self, "Sprint")
	elif Input.is_action_just_pressed("Jump"):
		Transitioned.emit(self, "Jump")
	if !Player.is_on_floor():
		Transitioned.emit(self, "Falling")
	if Input.is_action_just_pressed("Dodge") and Player.move_dir and key_timer.is_stopped():
		Transitioned.emit(self, "Dodge")
	#dodge_dir()

func Physics_Update(delta):
	Player.velocity.x = move_toward(Player.velocity.x, 0, Player.SPEED)
	Player.velocity.z = move_toward(Player.velocity.z, 0, Player.SPEED)
