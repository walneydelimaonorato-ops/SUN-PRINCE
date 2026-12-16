extends Node

@onready var HB: ProgressBar = %"Health Bar"
@onready var SHB: ProgressBar = %"SubHealth Bar"
@onready var HC: Label = %"Health Count"


@onready var MB: ProgressBar = %"Magic Bar"
@onready var SMB: ProgressBar = %"SubMagic Bar"
@onready var MC: Label = %"Magic Count"

@onready var SB: TextureProgressBar = %"Stamina Bar"
@onready var SSB: TextureProgressBar = %"SubStamina Bar"

var Param: bool = false

func _ready() -> void:
	PLY_SigBus.HUD_Update.connect(UPDT)
	PLY_SigBus.Low_Anim.connect(ass)
	UPDT()

func ass(Lower_Animation_Name: String):
	%Label.text = Lower_Animation_Name


func UPDT():
	HB.max_value = PLY_Data.Max_Health
	MB.max_value = PLY_Data.Max_Magic
	SB.max_value = PLY_Data.Max_Stamina
	
	HB.value = PLY_Data.Health
	MB.value = PLY_Data.Magic
	SB.value = PLY_Data.Stamina
	
	HC.text = str(PLY_Data.Health, "/", PLY_Data.Max_Health)
	MC.text = str(PLY_Data.Magic, "/", PLY_Data.Max_Magic)

func _process(delta: float) -> void:
	if SHB.value == PLY_Data.Health and SMB.value == PLY_Data.Magic and SSB.value == PLY_Data.Stamina:
		return
	
	#Fade_Stamina_Wheel(delta)
	
	if SHB.value >= PLY_Data.Health:
		SHB.value -= 0.25
	if SMB.value >= PLY_Data.Magic:
		SMB.value -= 0.25
	if SSB.value >= PLY_Data.Stamina:
		SSB.value -= 0.25
	else:
		SSB.value = PLY_Data.Stamina

func Fade_Stamina_Wheel(delta):
	if PLY_Data.Stamina != PLY_Data.Max_Stamina:
		return
	else:
		#if %Staminax.modulate.a < 0.01: # Fade IN
			#%Staminax.modulate.a += 0.05
		if %Staminax.modulate.a > 0.01: # Fade OUT
			%Staminax.modulate.a -= 0.05
