extends Node
@onready var respawn = $deathfall/AudioStreamPlayer3D
@onready var textarea =$vending_machine_12/textarea
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_textarea_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		$CanvasLayer2.start_dialogue()
		textarea.set_deferred("monitoring", false)


func _on_deathfall_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") :
		get_tree().call_deferred("reload_current_scene")
		respawn.play(0.5)
