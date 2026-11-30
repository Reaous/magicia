extends CanvasLayer

@onready var vendinganim = $"../vending_machine_12/AnimationPlayer"
@onready var label =$Label3D
@onready var lineno
@onready var is_active :bool = false
@onready var lines: Array[String] = ["oi , im ere to train you" , " yes you. ","you see the wand in ya hand?", "you should use it by building up mana (long press f)","and then realsing it as a manablast(left-click)","your goal for todays session is to beat all the pop up enemies", "and get the shipwheel to place on the bridge","to manouver it to the big island in the sky."]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func start_dialogue():
	vendinganim.play("talk")
	lineno=0
	is_active=true
	label.visible=true
	label.set_text(lines[lineno])

		
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_active and Input.is_action_just_pressed("ui_accept"):
		lineno += 1
		if lineno < lines.size():
			label.text = lines[lineno]
		else :
			is_active=false
			label.visible = false
			vendinganim.play("RESET")
			
