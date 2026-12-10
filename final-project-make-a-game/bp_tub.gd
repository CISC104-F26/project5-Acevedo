extends Area2D
var BPscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.BPstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if BPscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingBP = true
		Globalvar.BPstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	BPscoopable = true
	$BPlabel.visible = true


func _on_mouse_exited() -> void:
	BPscoopable = false
	$BPlabel.visible = false
