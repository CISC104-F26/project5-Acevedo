extends Area2D
var CDDscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.CDDstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if CDDscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingCDD = true
		Globalvar.CDDstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	CDDscoopable = true
	$CDDlabel.visible = true


func _on_mouse_exited() -> void:
	CDDscoopable = false
	$CDDlabel.visible = false
