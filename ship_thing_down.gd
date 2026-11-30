extends Node3D

@onready var text = $Label3D
@onready var shipthing =$MeshInstance3D
@onready var shiptext =$Label3D
@onready var bridgeani =$"../AnimationPlayer"


@onready var playerinside :bool = false
@onready var counttouch = 0
@onready var have_part:bool = false
@onready var audio = $AudioStreamPlayer3D
@onready var windaudio = $AudioStreamPlayer3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (playerinside ==true) :
		if have_part == true and counttouch==0:
			if Input.is_action_just_pressed("e"):
				audio.play()
				windaudio.play()
				shiptext.set_text("Press E to place the shipWheel down")
				shiptext.visible = false
				shipthing.visible = true
				print("put thing")
				counttouch += 1
				await get_tree().create_timer(3.0).timeout
				bridgeani.play(("fly"))
				
				
				
		else :
			shiptext.set_text("Go get the ship wheel from the island :D")
			print ("hi")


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


func _on_ship_thing_inhand() -> void:
	have_part = true
