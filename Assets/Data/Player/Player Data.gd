extends Node

var Player: CharacterBody3D

## Status
# Vitality
var Max_Health: int = 20
var Health: int = 20
# Mind
var Max_Magic: int = 40
var Magic: int = 40
# Endurance
var Max_Stamina: float = 20
var Stamina: float = 18

var Combat: bool = false

var Stamin_Regen_Act: bool = false
var Stamin_Regen_Countdown: float = 1.5
