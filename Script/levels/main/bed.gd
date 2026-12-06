extends Node3D

const PLAYER = preload("uid://yg4puxho81q7")

func _on_see():
	pass
	
func _on_click():
	var player = get_tree().get_first_node_in_group("player")
	if self.get_meta("Sit"):
		for child in self.get_children():
			if child.has_meta("SitPlace"):
				self.set_meta("Sit", false)
				player.sit(child.global_position, Vector3(-2.75, 2, -3.5))
func _ready() -> void:
	var player = get_tree().get_first_node_in_group("player")
	
	if player:
		await get_tree().create_timer(0.5).timeout
		player.eyes(false)
		_on_click()
		await get_tree().create_timer(0.5).timeout
		player.eyes(true)
	
func _process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player")
	if player and player.has_meta("Sitting"):
		if player.get_meta("Sitting") == false:
			self.set_meta("Sit", true)
