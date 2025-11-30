class_name fall_state
extends State


var Player : CharacterBody3D


func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Player.SPEED = Player.SPEED
	

func Update(_delta: float):
	if Player.is_on_floor():
		Transitioned.emit(self, "Idle")

func Physics_Update(delta):
	Player.velocity += Player.get_gravity() * delta
	if Player.direction:
		Player.velocity.x = Player.direction.x * Player.SPEED
		Player.velocity.z = Player.direction.z * Player.SPEED
	else:
		Player.velocity.x = move_toward(Player.velocity.x, 0, Player.SPEED)
		Player.velocity.z = move_toward(Player.velocity.z, 0, Player.SPEED)
	if Input.is_action_just_pressed("Jump") and Player.Jump_Max > Player.Jump_count:
		Transitioned.emit(self, "Jump")
