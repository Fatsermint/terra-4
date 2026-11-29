extends Node3D


func _on_see():
	pass

func _on_click():
	var player = get_tree().get_first_node_in_group("player")
	if self.get_meta("Sit"):
		for child in self.get_children():
			if child.has_meta("SitPlace"):
				self.set_meta("sit", false)
				player.sit(child.global_position, null)
		player.set_meta("SelfControl", false)
		player.set_meta("RotateHead", false)
		player.set_meta("Screen", true)
		var tween = create_tween()
		tween.tween_property(player, "global_rotation", $sit1.global_rotation, 1)
		
		$"../monitor/Sprite3D/SubViewport/monitorScreen".focus(true)
