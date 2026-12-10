extends Area2D
var MCCscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.MCCstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if MCCscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingMCC = true
		Globalvar.MCCstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	MCCscoopable = true
	$MCClabel.visible = true


func _on_mouse_exited() -> void:
	MCCscoopable = false
	$MCClabel.visible = false
