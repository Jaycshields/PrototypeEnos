extends CharacterBody3D

@onready var camera_mount: Node3D = $camera_mount
@onready var animation_player: AnimationPlayer = $Visuals/mixamo_base/AnimationPlayer


const JUMP_VELOCITY = 4.5

var rotation_y = deg_to_rad(45)
var min = deg_to_rad(-90)
var max = deg_to_rad(65)

var SPEED : float = 5.0
var input_dir
var direction

var Jump_Max = 2
var Jump_count = 0

@export var sens_horizontal = 0.5
@export var sens_vertical = 0.5


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func change_view():
	if Input.is_action_just_pressed("FirstPerson"):
		$camera_mount/FirstPerson.set_current(true)
	if Input.is_action_just_pressed("ThirdPerson"):
		$camera_mount/Camera3D.set_current(true)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * sens_horizontal))
		rotation_y -= deg_to_rad(event.relative.y * sens_vertical)
		rotation_y = clamp(rotation_y, min, max)
		camera_mount.rotation.x = rotation_y
		#camera_mount.rotate_x(deg_to_rad(-event.relative.y * sens_vertical))
		
		


func _physics_process(delta: float) -> void:
	print(Jump_count)
	change_view()
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("Jump"):
		Jump_count  += 1
	
	if is_on_floor():
		Jump_count = 0
	# Handle jump.
	#if Input.is_action_just_pressed("Jump") and is_on_floor():
		#velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	input_dir = Input.get_vector("Left", "Right", "Forward", "Back")
	direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#if direction:
		#velocity.x = direction.x * SPEED
		#velocity.z = direction.z * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
		#velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
