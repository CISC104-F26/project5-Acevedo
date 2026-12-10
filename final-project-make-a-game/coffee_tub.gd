extends Area2D
var COFFEEscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.COFFEEstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if COFFEEscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingCOFFEE = true
		Globalvar.COFFEEstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	COFFEEscoopable = true
	$COFFEElabel.visible = true


func _on_mouse_exited() -> void:
	COFFEEscoopable = false
	$COFFEElabel.visible = false
