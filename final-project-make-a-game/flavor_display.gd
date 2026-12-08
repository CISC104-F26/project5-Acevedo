extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.ScoopedFlavor == "Vanilla":
		frame = 0
		visible = true
	elif Globalvar.ScoopedFlavor == "Chocolate":
		frame = 1
		visible = true
	elif Globalvar.ScoopedFlavor == "Holy Fluffernutter":
		frame = 2
		visible = true
	elif Globalvar.ScoopedFlavor == "Raspberry Cheesecake":
		frame = 3
		visible = true
	elif Globalvar.ScoopedFlavor == "Delaware River Mud Pie":
		frame = 4
		visible = true
	elif Globalvar.ScoopedFlavor == "Blue Hen Tracks":
		frame = 5
		visible = true
	elif Globalvar.ScoopedFlavor == "1923":
		frame = 6
		visible = true
	elif Globalvar.ScoopedFlavor == "Peanut Cocoa Loco":
		frame = 7
		visible = true
	elif Globalvar.ScoopedFlavor == "Grandma's Gone Coconuts":
		frame = 8
		visible = true
	elif Globalvar.ScoopedFlavor == "Mint Chocolate Chip":
		frame = 9
		visible = true
	elif Globalvar.ScoopedFlavor == "Mint & Cookies":
		frame = 10
		visible = true
	elif Globalvar.ScoopedFlavor == "Peach Green Tea":
		frame = 11
		visible = true
	elif Globalvar.ScoopedFlavor == "All Nighter":
		frame = 12
		visible = true
	elif Globalvar.ScoopedFlavor == "Cookies & Cream":
		frame = 13
		visible = true
	elif Globalvar.ScoopedFlavor == "Nom Nom Nom":
		frame = 14
		visible = true
	elif Globalvar.ScoopedFlavor == "Tona Toffee":
		frame = 15
		visible = true
	elif Globalvar.ScoopedFlavor == "Cookie Dough Dynamite":
		frame = 16
		visible = true
	elif Globalvar.ScoopedFlavor == "Peach":
		frame = 17
		visible = true
	elif Globalvar.ScoopedFlavor == "Black Raspberry":
		frame = 18
		visible = true
	elif Globalvar.ScoopedFlavor == "Strawberry":
		frame = 19
		visible = true
	elif Globalvar.ScoopedFlavor == "Coffee":
		frame = 20
		visible = true
	elif Globalvar.ScoopedFlavor == "Butter Pecan":
		frame = 21
		visible = true
	elif Globalvar.ScoopedFlavor == "Blissful Bing Cherry":
		frame = 22
		visible = true
	elif Globalvar.ScoopedFlavor == "U-Be-Be-Baby":
		frame = 23
		visible = true
	else:
		visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_customer_correct_order() -> void:
	visible = false
