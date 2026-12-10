extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.gamecomplete:
		text = "You win!"
	elif Globalvar.gameover:
		text = "Game over!"
	else: text = "error"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
