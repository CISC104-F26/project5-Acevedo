extends Area2D
var PEACHscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.PEACHstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if PEACHscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingPEACH = true
		Globalvar.PEACHstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	PEACHscoopable = true
	$PEACHlabel.visible = true


func _on_mouse_exited() -> void:
	PEACHscoopable = false
	$PEACHlabel.visible = false
