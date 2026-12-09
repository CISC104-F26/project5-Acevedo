extends Label
var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	score = Globalvar.score
	text = "Score: " + str(score)


func _on_customer_correct_order() -> void:
	$"../Customer".CheckOrder = false
	Globalvar.score += 1
