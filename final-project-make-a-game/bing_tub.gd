extends Area2D
var BINGscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.BINGstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if BINGscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingBING = true
		Globalvar.BINGstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	BINGscoopable = true
	$BINGlabel.visible = true


func _on_mouse_exited() -> void:
	BINGscoopable = false
	$BINGlabel.visible = false
