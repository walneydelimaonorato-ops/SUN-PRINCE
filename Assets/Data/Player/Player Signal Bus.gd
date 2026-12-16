extends Node

# Sends inputs from root script to Input Manager
signal Send_Input(InputName: String)
# Updates the HUD
signal HUD_Update()
## Animation related
# Upper body animation calls
signal Low_Anim(Lower_Animation_Name: String)
# Lower body animation calls
signal Hig_Anim(Higher_Animation_Name: String)
# Triggers Stamina Regeneration
signal Stamina_Regeneration()
