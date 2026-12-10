extends Area2D
var ANscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.ANstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ANscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingAN = true
		Globalvar.ANstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	ANscoopable = true
	$ANlabel.visible = true


func _on_mouse_exited() -> void:
	ANscoopable = false
	$ANlabel.visible = false
