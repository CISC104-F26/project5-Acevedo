extends Area2D
var STRAWscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.STRAWstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if STRAWscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingSTRAW = true
		Globalvar.STRAWstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	STRAWscoopable = true
	$STRAWlabel.visible = true


func _on_mouse_exited() -> void:
	STRAWscoopable = false
	$STRAWlabel.visible = false
