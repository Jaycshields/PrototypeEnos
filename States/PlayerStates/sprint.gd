class_name sprint_state
extends State

var Player : CharacterBody3D

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Player.SPEED = 10.0
 
func Exit():
	pass

func Update(delta: float):
	pass


func Physics_Update(delta):
	if Player.direction:
		Player.velocity.x = Player.direction.x * Player.SPEED
		Player.velocity.z = Player.direction.z * Player.SPEED
	elif !Player.input_dir:
		Transitioned.emit(self, "Idle")
	if Input.is_action_just_released("Sprint"):
		Transitioned.emit(self, "Walk")
	elif Input.is_action_just_pressed("Jump"):
		Player.Jump_count  += 1
		Transitioned.emit(self, "Jump")
	if !Player.is_on_floor():
		Transitioned.emit(self, "Falling")
