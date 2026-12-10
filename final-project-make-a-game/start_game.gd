extends Button


func _ready() -> void:
	pass 


func _process(delta: float) -> void:
	pass

func _on_pressed() -> void:
	Globalvar.score = 0
	Globalvar.gameover = false
	Globalvar.gamecomplete = false
	Globalvar.DesiredFlavorInt = randi_range(1,24)
	Globalvar.DesiredConeInt = randi_range(1,6)
	Globalvar.savedcustomerframe = randi_range(0,5)
	GameClock.start()
	get_tree().change_scene_to_file("res://main_game.tscn")
