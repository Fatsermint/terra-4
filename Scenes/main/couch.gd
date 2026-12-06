extends Node3D
var sitPlaces = []
const PLAYER = preload("uid://yg4puxho81q7")

func _ready() -> void:
	print("runs")
	
	if self.get_meta("sit"):
		for child in self.get_children():
			if child.has_meta("SitPlace"):
				sitPlaces.append(child)
func _on_see():
	pass
func _on_click():
	var player = get_tree().get_first_node_in_group("player")
	if self.get_meta("sit"):
		for child in self.get_children():
			if child.has_meta("SitPlace"):
				self.set_meta("sit", false)
				print(child.name)
				player.sit(child.global_position, null)
				
func _process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player")
	if player and player.has_meta("Sitting"):
		if player.get_meta("Sitting") == false:
			self.set_meta("sit", true)
