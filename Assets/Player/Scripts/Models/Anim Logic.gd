extends Node

## Local Variables
# Speed & Direction related
var Sta: float = 0.1
var For_Walk: float = 0.0
var For_Jog: float = 0.0
var Bac_Walk: float = 8.0
var Bac_Jog: float = 8.0
var Sid: float = 0.0
# Combat related
var Comb: int = 0
var Hurt: int = 0

func _process(delta: float) -> void:
	%ColorRect.color = Color.RED
	Movement_Animations()

func Movement_Animations():
	var WS = PLY_Data.Player.global_transform.basis.inverse() * PLY_Data.Player.velocity
	var LS: Vector2 = Vector2(-WS.z, WS.x) ## X: Forwards Y: Sideways
	
	if LS.x <= Sta and LS.x >= -Sta: # Not moving
		PLY_SigBus.emit_signal("Low_Anim", "STATIONARY")
		
	else:
		
		if LS.x <= -Bac_Walk and LS.x >= -Bac_Jog: # Backstepping
			PLY_SigBus.emit_signal("Low_Anim", "BACKSHUFFLE")
			
		
		#if LS.x <= -Bac_Jog: # Backstepping
			#PLY_SigBus.emit_signal("Low_Anim", "BACKSTEP")
			
		
	%Label.text = str(LS.x)
	%ColorRect.color = Color.GREEN
