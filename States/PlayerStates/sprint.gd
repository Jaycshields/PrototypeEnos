class_name sprint_state
extends State

var Player : CharacterBody3D
var key_timer : Timer

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Player.SPEED = 10.0
	key_timer = get_tree().get_first_node_in_group("timer2")
 
func Exit():
	pass

func Update(delta: float):
	pass


func Physics_Update(delta):
	if Player.move_dir:
		Player.velocity.x = -Player.move_dir.x * Player.SPEED
		Player.velocity.z = -Player.move_dir.z * Player.SPEED
	elif !Player.move_dir:
		Transitioned.emit(self, "Idle")
	if Input.is_action_just_released("Sprint"):
		Transitioned.emit(self, "Walk")
	elif Input.is_action_just_pressed("Jump"):
		Player.Jump_count  += 1
		Transitioned.emit(self, "Jump")
	if !Player.is_on_floor():
		Transitioned.emit(self, "Falling")
	if Input.is_action_just_pressed("Dodge") and Player.move_dir and key_timer.is_stopped():
		Transitioned.emit(self, "Dodge")
