extends RigidBody3D

var dropped 

func _on_see():
	pass
func _on_click():
	if dropped:
		self.queue_free()
