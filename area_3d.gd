extends Area3D

var inside: bool = false
@onready var popupslist : Node3D =$"popup list"

func _on_body_entered (body:Node3D) -> void :
	print("SOMETHING ENTERED: ", body.name, " | groups: ", body.get_groups())
	if inside or not body.is_in_group("player"):
		return
	inside = true
	for target in popupslist.get_children():
		if target.has_method("popup"):
			target.popup()
		

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
