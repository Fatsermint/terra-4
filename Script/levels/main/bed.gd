extends Node3D

const PLAYER = preload("uid://yg4puxho81q7")

func _on_see():
	pass
	
func _on_click():
	var player = get_tree().get_first_node_in_group("player")
	player.wake_up()
