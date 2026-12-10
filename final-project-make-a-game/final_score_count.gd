extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.gamecomplete:
		text = "Final score: " + str(Globalvar.score)
		visible = true
	elif Globalvar.gameover:
		visible = false
	else:
		visible = true
		text = "Error"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
