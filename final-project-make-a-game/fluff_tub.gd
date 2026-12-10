extends Area2D
var FLUFFscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.FLUFFstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if FLUFFscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingFLUFF = true
		Globalvar.FLUFFstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	FLUFFscoopable = true
	$FLUFFlabel.visible = true


func _on_mouse_exited() -> void:
	FLUFFscoopable = false
	$FLUFFlabel.visible = false
