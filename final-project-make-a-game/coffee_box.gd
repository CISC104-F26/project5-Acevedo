extends Area2D
var grabbable = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if grabbable and Input.is_action_just_pressed("select"):
		Globalvar.COFFEEbox = true
		Globalvar.burdened = true
		get_tree().change_scene_to_file("res://main_game.tscn")
	pass


func _on_mouse_entered() -> void:
	grabbable = true

func _on_mouse_exited() -> void:
	grabbable = false
