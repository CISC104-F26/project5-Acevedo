extends Area2D
var BRscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.BRstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if BRscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingBR = true
		Globalvar.BRstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	BRscoopable = true
	$BRlabel.visible = true


func _on_mouse_exited() -> void:
	BRscoopable = false
	$BRlabel.visible = false
