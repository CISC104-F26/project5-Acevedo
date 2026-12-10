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
	if Globalvar.VANbox:
		Globalvar.VANstock = 2
		Globalvar.VANbox = false
		Globalvar.burdened = false
		$VANtub.visible = true
	if Globalvar.CHOCbox:
		Globalvar.CHOCstock = 2
		Globalvar.CHOCbox = false
		Globalvar.burdened = false
		$CHOCtub.visible = true
	if Globalvar.FLUFFbox:
		Globalvar.FLUFFstock = 2
		Globalvar.FLUFFbox = false
		Globalvar.burdened = false
		$FLUFFtub.visible = true
	if Globalvar.RCbox:
		Globalvar.RCstock = 2
		Globalvar.RCbox = false
		Globalvar.burdened = false
		$RCtub.visible = true
	if Globalvar.MUDbox:
		Globalvar.MUDstock = 2
		Globalvar.MUDbox = false
		Globalvar.burdened = false
		$MUDtub.visible = true
	if Globalvar.BHTbox:
		Globalvar.BHTstock = 2
		Globalvar.BHTbox = false
		Globalvar.burdened = false
		$BHTtub.visible = true
	if Globalvar.NINEbox:
		Globalvar.NINEstock = 2
		Globalvar.NINEbox = false
		Globalvar.burdened = false
		$NINEtub.visible = true
	if Globalvar.PCLbox:
		Globalvar.PCLstock = 2
		Globalvar.PCLbox = false
		Globalvar.burdened = false
		$PCLtub.visible = true
	if Globalvar.GMAbox:
		Globalvar.GMAstock = 2
		Globalvar.GMAbox = false
		Globalvar.burdened = false
		$GMAtub.visible = true
