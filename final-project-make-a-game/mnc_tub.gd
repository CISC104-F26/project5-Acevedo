extends Area2D
var MNCscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.MNCstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if MNCscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingMNC = true
		Globalvar.MNCstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	MNCscoopable = true
	$MNClabel.visible = true


func _on_mouse_exited() -> void:
	MNCscoopable = false
	$MNClabel.visible = false
