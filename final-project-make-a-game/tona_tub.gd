extends Area2D
var TONAscoopable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.TONAstock <= 0:
		visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if TONAscoopable and Input.is_action_just_pressed("select"):
		Globalvar.scoopingTONA = true
		Globalvar.TONAstock -= 1
		get_tree().change_scene_to_file("res://scoop_minigame.tscn")
	pass


func _on_mouse_entered() -> void:
	TONAscoopable = true
	$TONAlabel.visible = true


func _on_mouse_exited() -> void:
	TONAscoopable = false
	$TONAlabel.visible = false
