extends Area2D

var BHTscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.BHTstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if BHTscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingBHT = true
		Globalvar.BHTstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	BHTscoopable = true
	$BHTlabel.visible = true

func _on_mouse_exited() -> void:
	BHTscoopable = false
	$BHTlabel.visible = false
