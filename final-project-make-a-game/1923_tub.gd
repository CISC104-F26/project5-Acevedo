extends Area2D
var NINEscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.NINEstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if NINEscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingNINE = true
		Globalvar.NINEstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	NINEscoopable = true
	$NINElabel.visible = true


func _on_mouse_exited() -> void:
	NINEscoopable = false
	$NINElabel.visible = false
