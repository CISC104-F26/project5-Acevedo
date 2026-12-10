extends Area2D
var UBEscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.UBEstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if UBEscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingUBE = true
		Globalvar.UBEstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	UBEscoopable = true
	$UBElabel.visible = true


func _on_mouse_exited() -> void:
	UBEscoopable = false
	$UBElabel.visible = false
