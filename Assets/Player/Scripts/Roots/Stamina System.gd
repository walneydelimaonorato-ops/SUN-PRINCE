extends Node

@onready var Regen_Timer: Timer = %"Stamin Regen Timer"

func _ready() -> void:
	Regen_Timer.timeout.connect(Stamin_Regen_Activate)
	#PLY_SigBus.Stamina_Regeneration.connect(Settup_Timer)
	Settup_Timer()
func _physics_process(delta: float) -> void:
	Stamina_Process(delta)

func Stamin_Regen_Activate():
	PLY_Data.Stamin_Regen_Act = true

func Settup_Timer():
	Regen_Timer.wait_time = PLY_Data.Stamin_Regen_Countdown
	Regen_Timer.start()

func Stamina_Process(delta):
	if PLY_Data.Stamin_Regen_Act and PLY_Data.Stamina < PLY_Data.Max_Stamina:
		PLY_Data.Stamina += delta * 4
		PLY_SigBus.emit_signal("HUD_Update")
		if PLY_Data.Stamina >= PLY_Data.Max_Stamina:
			PLY_Data.Stamin_Regen_Act = false
			PLY_Data.Stamina = PLY_Data.Max_Stamina
