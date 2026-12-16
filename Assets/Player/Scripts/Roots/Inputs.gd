extends Node

func _ready() -> void:
	PLY_SigBus.Send_Input.connect(Input_Process)

func Input_Process(Input_Name):
	match Input_Name:
		"Aggressive":
			Attack()
			PLY_Data.Stamina = 2
			PLY_SigBus.emit_signal("HUD_Update")
		"Action":
			pass

func Attack():
	print("attack")
