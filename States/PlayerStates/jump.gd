class_name jump_state
extends State

var Player : CharacterBody3D
var jump_timer : Timer

func Enter():
	Player = get_tree().get_first_node_in_group("Player")
	jump_timer = get_tree().get_first_node_in_group("timer")
	jump_timer.start()
	Player.SPEED = Player.SPEED

func Update(_delta: float):
	pass

func Physics_Update(delta):
	Player.velocity.y = Player.JUMP_VELOCITY
	if Player.direction:
		Player.velocity.x = Player.direction.x * Player.SPEED
		Player.velocity.z = Player.direction.z * Player.SPEED
	else:
		Player.velocity.x = move_toward(Player.velocity.x, 0, Player.SPEED)
		Player.velocity.z = move_toward(Player.velocity.z, 0, Player.SPEED)


func _on_jump_timer_timeout() -> void:
	Transitioned.emit(self, "Fall")
