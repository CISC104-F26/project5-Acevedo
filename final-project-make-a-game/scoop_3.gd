extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globalvar.scoopedVAN = false
	Globalvar.scoopedCHOC = false
	Globalvar.scoopedFLUFF = false
	Globalvar.scoopedRC = false
	Globalvar.scoopedMUD = false
	Globalvar.scoopedBHT = false
	Globalvar.scoopedNINE = false
	Globalvar.scoopedPCL = false
	Globalvar.scoopedGMA = false
	Globalvar.scoopedMCC = false
	Globalvar.scoopedMNC = false
	Globalvar.scoopedPGT = false
	Globalvar.scoopedAN = false
	Globalvar.scoopedCNC = false
	Globalvar.scoopedNOM = false
	Globalvar.scoopedTONA = false
	Globalvar.scoopedCDD = false
	Globalvar.scoopedPEACH = false
	Globalvar.scoopedBR = false
	Globalvar.scoopedSTRAW = false
	Globalvar.scoopedCOFFEE = false
	Globalvar.scoopedBP = false
	Globalvar.scoopedBING = false
	Globalvar.scoopedUBE = false
	if Globalvar.PEACHbox:
		Globalvar.PEACHstock = 2
		Globalvar.PEACHbox = false
		Globalvar.burdened = false
		$PEACHtub.visible = true
	if Globalvar.BRbox:
		Globalvar.BRstock = 2
		Globalvar.BRbox = false
		Globalvar.burdened = false
		$BRtub.visible = true
	if Globalvar.STRAWbox:
		Globalvar.STRAWstock = 2
		Globalvar.STRAWbox = false
		Globalvar.burdened = false
		$STRAWtub.visible = true
	if Globalvar.COFFEEbox:
		Globalvar.COFFEEstock = 2
		Globalvar.COFFEEbox = false
		Globalvar.burdened = false
		$COFFEEtub.visible = true
	if Globalvar.BPbox:
		Globalvar.BPstock = 2
		Globalvar.BPbox = false
		Globalvar.burdened = false
		$BPtub.visible = true
	if Globalvar.BINGbox:
		Globalvar.BINGstock = 2
		Globalvar.BINGbox = false
		Globalvar.burdened = false
		$BINGtub.visible = true
	if Globalvar.UBEbox:
		Globalvar.UBEstock = 2
		Globalvar.UBEbox = false
		Globalvar.burdened = false
		$UBEtub.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
