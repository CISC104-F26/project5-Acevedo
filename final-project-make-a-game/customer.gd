extends AnimatedSprite2D
var DesiredFlavor
var DesiredCone
var CheckOrder = false
var ShowDialog = false
signal CorrectOrder
signal IncorrectOrder

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvar.DesiredFlavorInt:
		if Globalvar.DesiredFlavorInt == 1:
			DesiredFlavor = "Vanilla"
		if Globalvar.DesiredFlavorInt == 2:
			DesiredFlavor = "Chocolate"
		if Globalvar.DesiredFlavorInt == 3:
			DesiredFlavor = "Holy Fluffernutter"
		if Globalvar.DesiredFlavorInt == 4:
			DesiredFlavor = "Raspberry Cheesecake"
		if Globalvar.DesiredFlavorInt == 5:
			DesiredFlavor = "Delaware River Mud Pie"
		if Globalvar.DesiredFlavorInt == 6:
			DesiredFlavor = "Blue Hen Tracks"
		if Globalvar.DesiredFlavorInt == 7:
			DesiredFlavor = "1923"
		if Globalvar.DesiredFlavorInt == 8:
			DesiredFlavor = "Peanut Cocoa Loco"
		if Globalvar.DesiredFlavorInt == 9:
			DesiredFlavor = "Grandma's Gone Coconuts"
		if Globalvar.DesiredFlavorInt == 10:
			DesiredFlavor = "Mint Chocolate Chip"
		if Globalvar.DesiredFlavorInt == 11:
			DesiredFlavor = "Mint & Cookies"
		if Globalvar.DesiredFlavorInt == 12:
			DesiredFlavor = "Peach Green Tea"
		if Globalvar.DesiredFlavorInt == 13:
			DesiredFlavor = "All Nighter"
		if Globalvar.DesiredFlavorInt == 14:
			DesiredFlavor = "Cookies & Cream"
		if Globalvar.DesiredFlavorInt == 15:
			DesiredFlavor = "Nom Nom Nom"
		if Globalvar.DesiredFlavorInt == 16:
			DesiredFlavor = "Tona Toffee"
		if Globalvar.DesiredFlavorInt == 17:
			DesiredFlavor = "Cookie Dough Dynamite"
		if Globalvar.DesiredFlavorInt == 18:
			DesiredFlavor = "Peach"
		if Globalvar.DesiredFlavorInt == 19:
			DesiredFlavor = "Black Raspberry"
		if Globalvar.DesiredFlavorInt == 20:
			DesiredFlavor = "Strawberry"
		if Globalvar.DesiredFlavorInt == 21:
			DesiredFlavor = "Coffee"
		if Globalvar.DesiredFlavorInt == 22:
			DesiredFlavor = "Butter Pecan"
		if Globalvar.DesiredFlavorInt == 23:
			DesiredFlavor = "Blissful Bing Cherry"
		if Globalvar.DesiredFlavorInt == 24:
			DesiredFlavor = "U-Be-Be-Baby"
	if Globalvar.DesiredConeInt:
		if Globalvar.DesiredConeInt == 1:
			DesiredCone = "a Waffle Cone"
		if Globalvar.DesiredConeInt == 2:
			DesiredCone = "a Sugar Cone"
		if Globalvar.DesiredConeInt == 3:
			DesiredCone = "a Cake Cone"
		if Globalvar.DesiredConeInt == 4:
			DesiredCone = "a Small Cup"
		if Globalvar.DesiredConeInt == 5:
			DesiredCone = "a Medium Cup"
		if Globalvar.DesiredConeInt == 6:
			DesiredCone = "a Large Cup"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globalvar.takingOrder:
		ShowDialog = true
		$Dialog.text = "Hello. I'd like a scoop of " + DesiredFlavor + " in " + DesiredCone + "."
		$Dialog.visible = true
	elif Globalvar.deliveringOrder:
		ShowDialog = true
		if Globalvar.ScoopedFlavor == DesiredFlavor and Globalvar.Cone == DesiredCone:
			$Dialog.text = "Thank you!"
			$Dialog.visible = true
			await get_tree().create_timer(3.00).timeout
			ShowDialog = false
		else: 
			if ShowDialog:
				$Dialog.text = "This isn't what I ordered."
				$Dialog.visible = true
	else: pass
	if ShowDialog: $Dialog.visible = true
	else: $Dialog.visible = false
	if Input.is_action_just_pressed("Interact") and Globalvar.takingOrder:
		Globalvar.takingOrder = false
		await get_tree().create_timer(3.00).timeout
		ShowDialog = false
	if Input.is_action_just_pressed("Interact") and Globalvar.deliveringOrder:
		CheckOrder = true
		if CheckOrder: CorrectOrder.emit()
		CheckOrder = false
		Globalvar.deliveringOrder = false
		await get_tree().create_timer(3.00).timeout
		ShowDialog = false
