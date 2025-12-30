class_name fall_state
extends State


var Player : CharacterBody3D
var key_timer : Timer


func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	Player.SPEED = Player.SPEED
	key_timer = get_tree().get_first_node_in_group("timer2")
	

func Update(_delta: float):
	if Player.is_on_floor():
		Transitioned.emit(self, "Idle")
	if Input.is_action_just_pressed("Jump") and Player.Jump_Max > Player.Jump_count:
		Transitioned.emit(self, "Jump")
	if Input.is_action_just_pressed("Dodge") and Player.move_dir and key_timer.is_stopped():
		Transitioned.emit(self, "Dodge")

func Physics_Update(delta):
	Player.velocity += Player.get_gravity() * delta
	Player.velocity.x = Player.velocity.x
	Player.velocity.z = Player.velocity.z
	if Player.move_dir:
		Player.velocity.x = -Player.move_dir.x * Player.SPEED
		Player.velocity.z = -Player.move_dir.z * Player.SPEED
	#else:
		#Player.velocity.x = move_toward(Player.velocity.x, 0, Player.SPEED)
		#Player.velocity.z = move_toward(Player.velocity.z, 0, Player.SPEED)
