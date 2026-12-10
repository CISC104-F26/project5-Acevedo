extends Area2D
var VANscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.VANstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if VANscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingVAN = true
		Globalvar.VANstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	VANscoopable = true
	$VANlabel.visible = true

func _on_mouse_exited() -> void:
	VANscoopable = false
	$VANlabel.visible = false
