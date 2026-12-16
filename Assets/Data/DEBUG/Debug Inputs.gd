extends Node

func _process(delta: float) -> void:
	Chells()

func Chells():
	if Input.is_action_just_pressed("DIn Quit"):
		get_tree().quit()
