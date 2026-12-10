extends Area2D
var RCscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.RCstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if RCscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingRC = true
		Globalvar.RCstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	RCscoopable = true
	$RClabel.visible = true


func _on_mouse_exited() -> void:
	RCscoopable = false
	$RClabel.visible = false
