extends CharacterBody3D

@onready var Cam_Rig: Node3D = $"Camera Rig"
@onready var Model: MeshInstance3D = $MeshInstance3D

var MInput: Vector2 = Vector2.ZERO
var LInput: Vector2 = Vector2.ZERO

var MaL: bool = false

func _ready() -> void:
	PLY_Data.Player = self

func _physics_process(delta: float) -> void:
	print(PLY_Data.Stamina)
	MInput = Vector2(Input.get_axis("JIn RBac", "JIn RFor"), Input.get_axis("JIn RLef", "JIN RRig"))
	LInput = Vector2(Input.get_axis("JIn LDow", "JIn LUp"), Input.get_axis("JIn LLef", "JIn LRig"))
	
	Ground_Move()
	Look()
	Face_Camera()
	
	Gravity(delta)
	
	move_and_slide()
	Inputs()

func Gravity(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta

func Inputs():
	if Input.is_action_just_pressed("JIn Act"):
		PLY_SigBus.emit_signal("Send_Input", "Action")
	if Input.is_action_just_pressed("JIn Agg"):
		PLY_SigBus.emit_signal("Send_Input", "Aggressive")

func Ground_Move():
	var Move := Basis(Vector3.UP, Cam_Rig.global_rotation.y) * Vector3(MInput.y, 0, -MInput.x)
	velocity.x = Move.x * 10
	velocity.z = Move.z * 10

func Look():
	Cam_Rig.rotation_degrees.y -= LInput.y * 3
	Cam_Rig.rotation_degrees.x += LInput.x * 2
	
	Cam_Rig.rotation_degrees.y = wrapf(Cam_Rig.rotation_degrees.y, 0, 360)
	Cam_Rig.rotation_degrees.x = clampf(Cam_Rig.rotation_degrees.x, -85, 25)
func Face_Camera():
	if MInput == Vector2.ZERO:
		return
	var diff := wrapf(Cam_Rig.global_rotation.y - rotation.y, -PI, PI)
	rotation.y += diff
	Cam_Rig.rotation.y -= diff
