extends Node3D

@onready var sub_viewport: SubViewport = $Sprite3D/SubViewport

func _on_see():
	pass
func _on_click():
	pass
func _input(event: InputEvent) -> void:
	
	var player = get_tree().get_first_node_in_group("player")

	if player.get_meta("Screen") == true and event is InputEventKey:
		sub_viewport.push_input(event)
		get_viewport().set_input_as_handled()
