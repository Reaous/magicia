extends CharacterBody3D
@export var speed = 14 

@export var fall_acceleration = 75
var target_velocity = Vector3.ZERO
const sensitivity = 0.003

@onready var head =$head
@onready var camera =$head/Camera3D

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x *sensitivity)
		head.rotate_x(-event.relative.y *sensitivity)
		head.rotation.x = clamp(head.rotation.x,deg_to_rad(-10),deg_to_rad(40))
		
		

func _physics_process(delta):
	var direction = Vector3.ZERO
	
	if Input.is_action_pressed("move_right"):
		direction.x +=1 
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_backward"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
	if direction != Vector3.ZERO:
		direction = direction.normalized()
	
	
	var move_dir: Vector3 = (transform.basis * direction).normalized()
	target_velocity.x = move_dir.x*speed
	target_velocity.z = move_dir.z*speed
	
	if not is_on_floor():
		target_velocity.y= target_velocity.y - (fall_acceleration*delta)
	else :
		target_velocity.y=0
		
	velocity = target_velocity
	move_and_slide()
