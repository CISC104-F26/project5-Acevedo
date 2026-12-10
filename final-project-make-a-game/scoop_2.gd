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
	if Globalvar.MCCbox:
		Globalvar.MCCstock = 2
		Globalvar.MCCbox = false
		Globalvar.burdened = false
		$MCCtub.visible = true
	if Globalvar.MNCbox:
		Globalvar.MNCstock = 2
		Globalvar.MNCbox = false
		Globalvar.burdened = false
		$MNCtub.visible = true
	if Globalvar.PGTbox:
		Globalvar.PGTstock = 2
		Globalvar.PGTbox = false
		Globalvar.burdened = false
	if Globalvar.ANbox:
		Globalvar.ANstock = 2
		Globalvar.ANbox = false
		Globalvar.burdened = false
		$ANtub.visible = true
	if Globalvar.CNCbox:
		Globalvar.CNCstock = 2
		Globalvar.CNCbox = false
		Globalvar.burdened = false
		$CNCtub.visible = true
	if Globalvar.NOMbox:
		Globalvar.NOMstock = 2
		Globalvar.NOMbox = false
		Globalvar.burdened = false
		$NOMtub.visible = true
	if Globalvar.TONAbox:
		Globalvar.TONAstock = 2
		Globalvar.TONAbox = false
		Globalvar.burdened = false
		$TONAtub.visible = true
	if Globalvar.CDDbox:
		Globalvar.CDDstock = 2
		Globalvar.CDDbox = false
		Globalvar.burdened = false
		$CDDtub.visible = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
