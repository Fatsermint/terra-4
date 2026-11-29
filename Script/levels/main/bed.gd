extends Node3D

const PLAYER = preload("uid://yg4puxho81q7")

func _on_see():
	pass
	
func _on_click():
	var player = get_tree().get_first_node_in_group("player")
	if self.get_meta("Sit"):
		for child in self.get_children():
			if child.has_meta("SitPlace"):
				print(child.name)
				player.sit(child.global_position)
func _ready() -> void:
	var player = get_tree().get_first_node_in_group("player")
	await get_tree().create_timer(0.5).timeout
	player.wake_up()
	
