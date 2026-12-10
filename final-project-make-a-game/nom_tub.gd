extends Area2D
var NOMscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.NOMstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if NOMscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingNOM = true
		Globalvar.NOMstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	NOMscoopable = true
	$NOMlabel.visible = true


func _on_mouse_exited() -> void:
	NOMscoopable = false
	$NOMlabel.visible = false
