class_name jump_state
extends State

var Player : CharacterBody3D
var jump_timer : Timer
var key_timer : Timer

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	jump_timer = get_tree().get_first_node_in_group("timer")
	jump_timer.start()
	Player.SPEED = Player.SPEED
	key_timer = get_tree().get_first_node_in_group("timer2")

func Update(_delta: float):
	if Input.is_action_just_pressed("Dodge") and Player.move_dir and key_timer.is_stopped():
		Transitioned.emit(self, "Dodge")

func Physics_Update(delta):
	Player.velocity.y = Player.JUMP_VELOCITY
	Player.velocity.x = Player.velocity.x
	Player.velocity.z = Player.velocity.z
	if Player.move_dir:
		Player.velocity.x = -Player.move_dir.x * Player.SPEED
		Player.velocity.z = -Player.move_dir.z * Player.SPEED
	#else:
		#Player.velocity.x = move_toward(Player.velocity.x, 0, Player.SPEED)
		#Player.velocity.z = move_toward(Player.velocity.z, 0, Player.SPEED)


func _on_jump_timer_timeout() -> void:
	Transitioned.emit(self, "Fall")
