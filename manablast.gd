extends Node3D
const speed = 40 

var has_hit: bool = false



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
@onready var mesh= $MeshInstance3D
@onready var ray = $RayCast3D
@onready var impactsound = $AudioStreamPlayer3D
@onready var winimpactsound =$winimpact


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta:float) -> void:
	if has_hit:
		return
	position += transform.basis * Vector3(0,0,-speed)* delta
	if ray.is_colliding():
		var raycollidingthing = ray.get_collider()
		print(raycollidingthing.name)
		if raycollidingthing.is_in_group("target"):
			winimpactsound.play()
			print("ouch")
			raycollidingthing.hited()
		else:
			impactsound.play()

		has_hit=true
		mesh.visible=false
		await get_tree().create_timer(1).timeout
		queue_free()
		
