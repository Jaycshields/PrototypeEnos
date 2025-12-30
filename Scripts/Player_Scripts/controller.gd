class_name controller
extends Node

var camera_mount: Node3D
var Player : CharacterBody3D
var Visual : Node3D
var third : Camera3D


var rotation_y = deg_to_rad(45)
var rotation_x = deg_to_rad(45)
var min = deg_to_rad(-90)
var max = deg_to_rad(65)

var target_distance



@export var sens_horizontal = 0.5
@export var sens_vertical = 0.5

@export var zoom_speed = 1.2
@export var min_distance = 0.5
@export var max_distance = 3.0
@export var smoothness = 10.0

enum States {
	Combat_Cam,
	NonCombat_Cam,
	FirstPerson_Cam
}

var Player_State = States.NonCombat_Cam


func _ready() -> void:
	camera_mount = get_tree().get_first_node_in_group("mount")
	Player = get_tree().get_first_node_in_group("Player")
	Visual = get_tree().get_first_node_in_group("Vis")
	third = get_tree().get_first_node_in_group("3rd")
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	target_distance = third.position.z


func _input(event: InputEvent) -> void:
	if  Player_State == States.NonCombat_Cam:
		if event is InputEventMouseMotion:
			rotation_x += deg_to_rad(-event.relative.x * sens_horizontal)
			rotation_y -= deg_to_rad(event.relative.y * sens_vertical)
			rotation_y = clamp(rotation_y, min, max)
			camera_mount.rotation.x = rotation_y
			camera_mount.rotation.y = rotation_x
	if Input.is_action_just_pressed("FirstPerson") and Player_State != States.FirstPerson_Cam:
		Player_State = States.FirstPerson_Cam
	if Player_State == States.FirstPerson_Cam:
		if event is InputEventMouseMotion:
			Visual.rotation.y = camera_mount.rotation.y
			camera_mount.rotate_y(deg_to_rad(-event.relative.x * sens_horizontal))
			rotation_y -= deg_to_rad(event.relative.y * sens_vertical)
			rotation_y = clamp(rotation_y, min, max)
			camera_mount.rotation.x = rotation_y
	if Input.is_action_just_pressed("ThirdPerson") and Player_State == States.FirstPerson_Cam:
		Player_State = States.NonCombat_Cam
	if Input.is_action_just_pressed("DrawSheathe") and Player_State == States.NonCombat_Cam:
		Player_State = States.Combat_Cam
	elif Input.is_action_just_pressed("DrawSheathe") and Player_State == States.Combat_Cam:
		Player_State = States.NonCombat_Cam
	if Player_State == States.Combat_Cam:
		if event is InputEventMouseMotion:
			camera_mount.rotate_y(deg_to_rad(-event.relative.x * sens_horizontal))
			rotation_y -= deg_to_rad(event.relative.y * sens_vertical)
			rotation_y = clamp(rotation_y, min, max)
			camera_mount.rotation.x = rotation_y
	if event is InputEventMouseButton and event.pressed and Player_State != States.FirstPerson_Cam:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			target_distance -= zoom_speed
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			target_distance += zoom_speed
	target_distance = clamp(target_distance, min_distance, max_distance)

func _process(delta: float) -> void:
	if Player_State == States.Combat_Cam:
		Visual.rotation.y = lerp_angle(Visual.rotation.y, camera_mount.rotation.y, delta * 10.0)
	if  Player_State == States.NonCombat_Cam:
		Visual.rotation.y = Visual.rotation.y
		if Player.move_dir:
			_rotate_toward_direction(Player.move_dir, delta)
		print(Visual.rotation.y)
	third.position.z = lerp(third.position.z, target_distance, smoothness * delta)
	target_distance = third.position.z


func _rotate_toward_direction(dir: Vector3, delta):
		var turn_speed = 10.0
		var target_rotation = atan2(Player.move_dir.x, Player.move_dir.z)
		Visual.rotation.y = lerp_angle(Visual.rotation.y, target_rotation, turn_speed * delta)
		
