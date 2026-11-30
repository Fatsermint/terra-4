extends Node3D

@onready var camera: Camera3D = $Camera3D
@onready var animation: AnimationPlayer = $Camera3D/AnimationPlayer

func action():
	var player = get_tree().get_first_node_in_group("player")
	player.set_meta("RotateHead", false)
	player.set_meta("SelfControl", false)
	animation.play("hold")
	camera.current = true
	$AnimationPlayer.play("ice_drop")
	await get_tree().create_timer(2).timeout
	GlobalScript.ChangeScene("uid://r2apln1uwkqd")
	print("Aaaaaaaaaaaaa")
	
