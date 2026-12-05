extends Node3D

@onready var sub_viewport: SubViewport = $Sprite3D/SubViewport

func _on_see():
	pass
func _on_click():
	pass
	#var player = get_tree().get_first_node_in_group("player")
	#if player.get_meta("Screen") == false:
		#var tween = create_tween()
		#tween.set_parallel(true)
		#tween.tween_property(player, "position", $sit1.global_position, 1)
		#tween.tween_property(player, "rotation", $sit1.global_rotation, 1)
		
		#player.set_meta("SelfControl", false)
		#player.set_meta("RotateHead", false)
	#	player.set_meta("Screen", true)
	
	
	#$Sprite3D/SubViewport/monitorScreen.focus(true)
func _input(event: InputEvent) -> void:
	
	var player = get_tree().get_first_node_in_group("player")
	print(player)
	if player.get_meta("Screen") == true and event is InputEventKey:
		sub_viewport.push_input(event)
		get_viewport().set_input_as_handled()
