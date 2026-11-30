extends CharacterBody3D


var speed 
const sprintspeed = 30
const walkspeed =14
@export var fall_acceleration = 45
var target_velocity = Vector3.ZERO
const sensitivity = 0.003

#fov shit (mortal sin style yeahhhhhhhh ;D)
const base_fov = 100
const fov_change = 1.5

@export var jumpspeed : float = 20

@onready var head =$head
@onready var camera =$head/Camera3D


@onready var wandanim = $wand/AnimationPlayer
@onready var wand =$wand/RayCast3D
@onready var buildup = $AudioStreamPlayer3D2
var manablast = load("res://manablast.tscn")
var individual

##audio phiwwsh swish 


func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	


func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x *sensitivity)
		head.rotate_x(-event.relative.y *sensitivity)
		head.rotation.x = clamp(head.rotation.x,deg_to_rad(-30),deg_to_rad(40))
		
		

func _physics_process(delta):
	var direction = Vector3.ZERO
	
	#playerspeedshi
	if Input.is_action_pressed ("sprint"):
		speed = sprintspeed
	else :
		speed =walkspeed

	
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
	
	if is_on_floor():
		target_velocity.y = 0
		if Input.is_action_pressed("jump"):
			target_velocity.y = jumpspeed
	else :
		target_velocity.y -=fall_acceleration*delta
		
	velocity = target_velocity
	move_and_slide()
	
	#fov thingies 
	var velocity_clamp = clamp(velocity.length(),0.5, sprintspeed*1)
	var target_fov = base_fov +fov_change*velocity_clamp*0.5
	camera.fov =lerp(camera.fov,target_fov,delta*8)
	
	#ooo animation swish pwish
	if Input.is_action_pressed("prepare"):
		if !wandanim.is_playing():
			wandanim.play("prepare")
			wandanim.queue("spin")
		if  not buildup.playing and wandanim.current_animation =="spin":
			buildup.play()
			
		if Input.is_action_just_pressed("shoot") and wandanim.current_animation =="spin":
			individual=manablast.instantiate()
			individual.position = wand.global_position
			individual.transform.basis =camera.global_transform.basis
			get_parent().add_child(individual)
	if Input.is_action_just_released("prepare"):
		buildup.stop()
		wandanim.stop()
		
	


	pass # Replace with function body.
