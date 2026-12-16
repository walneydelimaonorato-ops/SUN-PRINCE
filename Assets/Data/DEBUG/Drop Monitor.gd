extends Node

@onready var TBoo: Control = $"../../Templates/Bool"
@onready var TStr: Control = $"../../Templates/String"
@onready var TNum: HBoxContainer = $"../../Templates/Number"

@onready var DMonitor: Control = %"Drop Monitor"

func _physics_process(delta: float) -> void:
	Monitor("Health", "TNum")

func Monitor(Variable: String, Type: String = "TStr", Slot: BoxContainer = DMonitor, Prefix: String = "PLY_Data"):
	if !get_tree().get_root().find_child(Variable, true, false):
		Add_Moni(Variable, Type, Slot)
	else:
		Upd_Moni(Prefix, Variable, Type)

func Add_Moni(Variable, Type, Slot):
	var NeMoTe: = get_tree().get_root().find_child(Type, true, false)
	var NeMo: = NeMoTe.duplicate()
	NeMo.name = Variable
	
	Slot.add_child(NeMo)
	NeMo.owner = Slot
	NeMo.visible = true

func Upd_Moni(Prefix, Variable, Type):
	var Mo = get_tree().get_root().find_child(Variable, true, false)
	var Mo_Nam = Mo.find_child("Name", true, false)
	var Mo_Val = Mo.find_child("Value", true, false)
	
	var AuLo: Node = get_tree().get_root().find_child(Prefix, true, false)
	
	
	if !AuLo:
		Mo_Nam.text = "NO AUTOLOAD"
		Mo_Val.visible = false
		Mo_Nam.modulate = Color.RED
		return
	
	Mo_Nam.text = str(Variable)
	
	match Type:
		"TStr":
			pass
		"TBoo":
			if AuLo[Variable] == true:
				Mo_Val.modulate = Color.GREEN
			else:
				Mo_Val.modulate = Color.RED
		"TNum":
			if AuLo[Variable] < 0.0:
				Mo_Val.modulate = Color.RED
			elif AuLo[Variable] == 0.0:
				Mo_Val.modulate = Color.WHITE
			elif AuLo[Variable] > 0.0:
				Mo_Val.modulate = Color.GREEN
			
			Mo_Val.text = str(snappedf(AuLo[Variable], 0.1))

func Anim_Moni():
	pass
