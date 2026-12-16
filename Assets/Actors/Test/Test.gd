extends Node
@onready var N: Node3D = $"../Node3D"

func _ready() -> void:
	N.visible = false

func _process(delta: float) -> void:
	if N.visible == true:
		N.look_at(PLY_Data.Player.position)

func _on_area_3d_area_entered(area: Area3D) -> void:
	N.visible = true

func _on_area_3d_area_exited(area: Area3D) -> void:
	N.visible = false
