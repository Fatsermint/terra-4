extends CSGBox3D



func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.name == "Player":
		await get_tree().create_timer(0.8).timeout
		var tween = create_tween()
		await tween.tween_property(self, "position", Vector3(self.global_position.x, -25, self.global_position.z), 0.5).finished
		self.queue_free() 
