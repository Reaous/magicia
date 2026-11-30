extends Node3D

@onready var text = $Label3D
@onready var shipthing =$MeshInstance3D
@onready var shiptext =$Label3D


@onready var playerinside :bool = false
@onready var counttouch = 0
@onready var audio = $AudioStreamPlayer3D
signal inhand
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (playerinside ==true) :
		if Input.is_action_just_pressed("e"):
			audio.play()
			shiptext.visible = false
			shipthing.visible = false
			print("taken thing")
			inhand.emit()
			counttouch += 1


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print ("it works eureka basn nakjc iwrej ")
		playerinside =true
		if counttouch ==0 :
			text.visible = true
			

func _on_area_3_dship_body_exited(body: Node3D) -> void:
	print("nooo dont leabe :( ")
	text.visible = false
	playerinside= false
